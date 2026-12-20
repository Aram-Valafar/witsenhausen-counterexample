import Batteries.Tactic.OpenPrivate
import Discharge.ValueFirstMatrix.MomentsCore
import Discharge.ValueSecondMatrix.Data

/-! Midpoint quadrature on the 26-coefficient curves of the wider sheet.
The signed intervals, grid and second-order jet operations are shared by both sheets. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.MomentsCore

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge
open CalLinksCore CalLinksKernel CalLinksEval CalLinksDriver CalLinksBands
open ValueFirstMatrix.NatKernel ValueFirstMatrix.MomentsCore
open ValueSecondMatrix.Data

def intDiv28Iv (n : ℤ) : Iv :=
    let a := n.natAbs
    let D : ℕ := 10 ^ 28
    let lo := (a * S) / D
    let hi := (a * S + (D - 1)) / D
    if n < 0 then ⟨SN.negOf hi, SN.negOf lo⟩ else ⟨SN.pos lo, SN.pos hi⟩

open private intDivPow_sound from Discharge.CalLinksBands in
theorem intDiv28Iv_sound (n : ℤ) : (intDiv28Iv n).Has ((n : ℝ) / 10 ^ 28) := by
    have h := intDivPow_sound n (D := 10 ^ 28) (by norm_num)
    rw [Nat.cast_pow, Nat.cast_ofNat] at h
    exact h

def loInE28 : Fin 6 → ℤ
    | ⟨0, _⟩ => 0
    | ⟨1, _⟩ => 32946247235182830000000000000
    | ⟨2, _⟩ => 99636104054499270000000000000
    | ⟨3, _⟩ => 168723172208056440000000000000
    | ⟨4, _⟩ => 241688413390962520000000000000
    | ⟨5, _⟩ => 319721371922356280000000000000

def hiInE28 : Fin 6 → ℤ
    | ⟨0, _⟩ => 32946245235182830000000000000
    | ⟨1, _⟩ => 99636102054499270000000000000
    | ⟨2, _⟩ => 168723170208056440000000000000
    | ⟨3, _⟩ => 241688411390962520000000000000
    | ⟨4, _⟩ => 319720571922356280000000000000
    | ⟨5, _⟩ => 403688400000000000000000000000

def loOutE28 : Fin 6 → ℤ
    | ⟨0, _⟩ => 0
    | ⟨1, _⟩ => 32946245235182830000000000000
    | ⟨2, _⟩ => 99636102054499270000000000000
    | ⟨3, _⟩ => 168723170208056440000000000000
    | ⟨4, _⟩ => 241688411390962520000000000000
    | ⟨5, _⟩ => 319720571922356280000000000000

def hiOutE28 : Fin 6 → ℤ
    | ⟨0, _⟩ => 32946247235182830000000000000
    | ⟨1, _⟩ => 99636104054499270000000000000
    | ⟨2, _⟩ => 168723172208056440000000000000
    | ⟨3, _⟩ => 241688413390962520000000000000
    | ⟨4, _⟩ => 319721371922356280000000000000
    | ⟨5, _⟩ => 403744900000000000000000000000

def lRefE28 : Fin 6 → ℤ
    | ⟨0, _⟩ => -32946246235182816645415760748
    | ⟨1, _⟩ => 32946246235182816645415760748
    | ⟨2, _⟩ => 99636103054499198934723907767
    | ⟨3, _⟩ => 168723171208054127648972387173
    | ⟨4, _⟩ => 241688412390318356513284141148
    | ⟨5, _⟩ => 319720968907385478925999073126

def rRefE28 : Fin 6 → ℤ
    | ⟨0, _⟩ => 32946246235182816645415760748
    | ⟨1, _⟩ => 99636103054499198934723907767
    | ⟨2, _⟩ => 168723171208054127648972387173
    | ⟨3, _⟩ => 241688412390318356513284141148
    | ⟨4, _⟩ => 319720968907385478925999073126
    | ⟨5, _⟩ => 403716631109235662545275115222

def cZeroIv (bi : Fin 6) : Fin 26 → Iv := fun j =>
    if j.val = 0 then Iv.zero else intDiv28Iv (coefficients bi.castSucc.castSucc j)

def runMinLoop (cZ : Fin 26 → Iv) (halfIv twoMid alpIv betIv : Iv) :
    List SN → Bool × List Iv → Bool × List Iv
  | s0 :: s1 :: rest, (ok, acc) =>
    let dy := (SN.sub s1 s0).mag
    let smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
    let sIv : Iv := ⟨s0, s1⟩
    let um := alpIv.add (betIv.mul smIv)
    let dm := chebEvalIv 26 cZ um
    let d8m := eightIv.mul dm
    let hsm := halfIv.mul smIv
    let wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
    let wm := wArgM.exp
    let eArgM := (Iv.pt negHalfSN).mul dm.sq
    let wem := wm.mul eArgM.exp
    let sJ := Jet2.var sIv
    let uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
    let dJ := chebEvalJet2 26 cZ uJ
    let d8J := (Jet2.const eightIv).mul dJ
    let hsJ := (Jet2.const halfIv).mul sJ
    let wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
    let wJ := wArgJ.exp
    let eArgJ := (Jet2.const (Iv.pt negHalfSN)).mul dJ.sq
    let weJ := wJ.mul eArgJ.exp
    let ok' := ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v
    runMinLoop cZ halfIv twoMid alpIv betIv (s1 :: rest) (ok', updateMoments dy d8m d8J acc wem weJ)
  | _, st => st

def evalMinPiece (bi : Fin 6) : Bool × List Iv :=
  let loE := loInE28 bi; let hiE := hiInE28 bi
  let lR := lRefE28 bi; let rR := rRefE28 bi
  let midIv := (intDiv28Iv loE |>.add (intDiv28Iv hiE)).divNat 2
  let halfIv := (intDiv28Iv hiE |>.sub (intDiv28Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv28Iv (rR - lR)
  let alpIv := (intDiv28Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv28Iv (hiE - loE)).divPos denR
  let (ok, acc) := runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv
    (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi)) (isPosIv denR, List.replicate 20 Iv.zero)
  (ok, acc.map (halfIv.mul ·))

def runWoutLoop (cZ : Fin 26 → Iv) (kc : List (Bool × ℕ)) (halfIv twoMid alpIv betIv : Iv) :
    List SN → Bool × List Iv → Bool × List Iv
  | s0 :: s1 :: rest, (ok, acc) =>
    let dy := (SN.sub s1 s0).mag
    let smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
    let sIv : Iv := ⟨s0, s1⟩
    let um := alpIv.add (betIv.mul smIv)
    let dm := chebEvalIv 26 cZ um
    let d8m := eightIv.mul dm
    let km := polyEvalIv kc dm
    let hsm := halfIv.mul smIv
    let wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
    let wm := wArgM.exp
    let eArgM := dm.sq.neg
    let wem := (wm.mul eArgM.exp).divPos km
    let sJ := Jet2.var sIv
    let uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
    let dJ := chebEvalJet2 26 cZ uJ
    let d8J := (Jet2.const eightIv).mul dJ
    let kJ := polyEvalJet2 kc dJ
    let hsJ := (Jet2.const halfIv).mul sJ
    let wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
    let wJ := wArgJ.exp
    let eArgJ := dJ.sq.neg
    let weJ := (wJ.mul eArgJ.exp).divPos kJ
    let ok' := ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v &&
               isPosIv km && isPosIv kJ.v && isPosIv kJ.v.sq
    runWoutLoop cZ kc halfIv twoMid alpIv betIv (s1 :: rest) (ok', updateMoments dy d8m d8J acc wem weJ)
  | _, st => st

def evalWoutPiece (bi : Fin 6) : Bool × List Iv :=
  let loE := loOutE28 bi; let hiE := hiOutE28 bi
  let lR := lRefE28 bi; let rR := rRefE28 bi
  let midIv := (intDiv28Iv loE |>.add (intDiv28Iv hiE)).divNat 2
  let halfIv := (intDiv28Iv hiE |>.sub (intDiv28Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv28Iv (rR - lR)
  let alpIv := (intDiv28Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv28Iv (hiE - loE)).divPos denR
  let (ok, acc) := runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv
    (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi)) (isPosIv denR, List.replicate 27 Iv.zero)
  (ok, acc.map (halfIv.mul ·))

def pdfMidScaled128 (loE hiE : ℤ) (sB : ℕ) : ℕ × ℕ :=
  let sumE := (loE + hiE).natAbs
  let num := sumE * sumE - 200 * sB * (10 ^ 53)
  let den := 200 * (10 ^ 56)
  let sc := ScalarIntegrals.Fixed.scale
  let dec := ScalarIntegrals.Fixed.decay num den
  let phiLo := ScalarIntegrals.Fixed.Pi.constant - 1
  let phiHi := ScalarIntegrals.Fixed.Pi.constant + 1
  let denom := 5 * (10 ^ 90) * sc
  let pDn := ((phiLo * (dec - 10 ^ 21)) <<< 128) / denom
  let pUp := (((phiHi * (dec + 10 ^ 21)) <<< 128) + denom - 1) / denom
  (pDn, pUp)

def checkListScaled128 (pDn pUp : ℕ) (useFact : Bool) :
    ℕ → ℕ → List Iv → List SIv → Bool
  | _, _, [], [] => true
  | m, p8, I :: Is, t :: ts =>
    let den := if useFact then p8 * m.factorial else p8
    checkIvScaled128InSIv I pDn pUp den t && checkListScaled128 pDn pUp useFact (m + 1) (p8 * 8) Is ts
  | _, _, _, _ => false

def checkPieceMoments (bi : Fin 6) : Bool :=
  let sB := sBand bi.val
  let (pInDn, pInUp) := pdfMidScaled128 (loInE28 bi) (hiInE28 bi) sB
  let (pOutDn, pOutUp) := pdfMidScaled128 (loOutE28 bi) (hiOutE28 bi) sB
  let (okIn, minIvs) := evalMinPiece bi
  let (okOut, woutIvs) := evalWoutPiece bi
  okIn && okOut &&
  checkListScaled128 pInDn pInUp true 0 1 minIvs (mInZ bi.val) &&
  checkListScaled128 pOutDn pOutUp false 0 1 woutIvs (wOutZ bi.val)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.MomentsCore
