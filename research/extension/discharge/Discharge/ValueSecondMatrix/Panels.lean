import Discharge.ValueSecondMatrix.MomentsCore

/-! Split a quadrature run at a grid point. The shared endpoint is retained on
both sides, so each panel is evaluated exactly once. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

open Witsenhausen.Anchor.Discharge
open CalLinksKernel ValueSecondMatrix.Data ValueSecondMatrix.MomentsCore
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore (mkSGrid nPanelsHalf isPosIv)

abbrev Acc := Bool × List Iv
abbrev State := Acc × Acc

private theorem splitMin (cZ : Fin 26 → Iv) (h m a b : Iv)
    (n : ℕ) (g : List SN) (s : Acc) :
    runMinLoop cZ h m a b g s =
      runMinLoop cZ h m a b (g.drop n)
        (runMinLoop cZ h m a b (g.take (n + 1)) s) := by
  induction n generalizing g s with
  | zero => cases g <;> rfl
  | succ n ih =>
    match g, s with
    | [], _ => rfl
    | [_], _ => simp only [List.drop_succ_cons, List.drop_nil, List.take_succ_cons, List.take_nil]; rfl
    | x :: y :: xs, (ok, acc) =>
      simp only [List.drop_succ_cons, List.take_succ_cons, runMinLoop]
      exact ih (y :: xs) _

private theorem splitWout (cZ : Fin 26 → Iv) (kc : List (Bool × ℕ)) (h m a b : Iv)
    (n : ℕ) (g : List SN) (s : Acc) :
    runWoutLoop cZ kc h m a b g s =
      runWoutLoop cZ kc h m a b (g.drop n)
        (runWoutLoop cZ kc h m a b (g.take (n + 1)) s) := by
  induction n generalizing g s with
  | zero => cases g <;> rfl
  | succ n ih =>
    match g, s with
    | [], _ => rfl
    | [_], _ => simp only [List.drop_succ_cons, List.drop_nil, List.take_succ_cons, List.take_nil]; rfl
    | x :: y :: xs, (ok, acc) =>
      simp only [List.drop_succ_cons, List.take_succ_cons, runWoutLoop]
      exact ih (y :: xs) _

def runMin (bi : Fin 6) (g : List SN) (s : Acc) : Acc :=
  let loE := loInE28 bi; let hiE := hiInE28 bi
  let lR := lRefE28 bi; let rR := rRefE28 bi
  let midIv := (intDiv28Iv loE |>.add (intDiv28Iv hiE)).divNat 2
  let halfIv := (intDiv28Iv hiE |>.sub (intDiv28Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv28Iv (rR - lR)
  let alpIv := (intDiv28Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv28Iv (hiE - loE)).divPos denR
  runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv g s

private theorem runMin_split (bi : Fin 6) (g : List SN) (s : Acc) (n : ℕ) :
    runMin bi g s = runMin bi (g.drop n) (runMin bi (g.take (n + 1)) s) := by
  unfold runMin
  exact splitMin _ _ _ _ _ n g s

def runWout (bi : Fin 6) (g : List SN) (s : Acc) : Acc :=
  let loE := loOutE28 bi; let hiE := hiOutE28 bi
  let lR := lRefE28 bi; let rR := rRefE28 bi
  let midIv := (intDiv28Iv loE |>.add (intDiv28Iv hiE)).divNat 2
  let halfIv := (intDiv28Iv hiE |>.sub (intDiv28Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv28Iv (rR - lR)
  let alpIv := (intDiv28Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv28Iv (hiE - loE)).divPos denR
  runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv g s

private theorem runWout_split (bi : Fin 6) (g : List SN) (s : Acc) (n : ℕ) :
    runWout bi g s = runWout bi (g.drop n) (runWout bi (g.take (n + 1)) s) := by
  unfold runWout
  exact splitWout _ _ _ _ _ _ n g s

def initial (bi : Fin 6) : State :=
  let ok := isPosIv (intDiv28Iv (rRefE28 bi - lRefE28 bi))
  ((ok, List.replicate 20 Iv.zero), (ok, List.replicate 27 Iv.zero))

def grid (bi : Fin 6) (j : ℕ) : List SN := (mkSGrid (nPanelsHalf bi)).drop (16 * j)

def step (bi : Fin 6) (j : ℕ) (s : State) : State :=
  let g := (grid bi j).take 17
  (runMin bi g s.1, runWout bi g s.2)

def finish (bi : Fin 6) (s : State) : Bool :=
  let hi := (intDiv28Iv (hiInE28 bi) |>.sub (intDiv28Iv (loInE28 bi))).divNat 2
  let ho := (intDiv28Iv (hiOutE28 bi) |>.sub (intDiv28Iv (loOutE28 bi))).divNat 2
  let (mi, ma) := pdfMidScaled128 (loInE28 bi) (hiInE28 bi) (sBand bi.val)
  let (wi, wa) := pdfMidScaled128 (loOutE28 bi) (hiOutE28 bi) (sBand bi.val)
  s.1.1 && s.2.1 &&
  checkListScaled128 mi ma true 0 1 (s.1.2.map (hi.mul ·)) (mInZ bi.val) &&
  checkListScaled128 wi wa false 0 1 (s.2.2.map (ho.mul ·)) (wOutZ bi.val)

def complete (bi : Fin 6) (j : ℕ) (s : State) : Bool :=
  finish bi (runMin bi (grid bi j) s.1, runWout bi (grid bi j) s.2)

theorem start (bi : Fin 6) : checkPieceMoments bi = complete bi 0 (initial bi) := by
  simp only [checkPieceMoments, evalMinPiece, evalWoutPiece, complete, finish, runMin,
    runWout, initial, grid, Nat.mul_zero, List.drop_zero]

theorem advance (bi : Fin 6) (j : ℕ) (s : State) :
    complete bi j s = complete bi (j + 1) (step bi j s) := by
  have h : grid bi (j + 1) = (grid bi j).drop 16 := by
    simp [grid, List.drop_drop, Nat.mul_add]
  unfold complete
  rw [runMin_split bi (grid bi j) s.1 16, runWout_split bi (grid bi j) s.2 16, h]
  rfl

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels
