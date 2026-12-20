import Discharge.EndsCalc
import AnchorCalData

/-! The model computation of `EndsCalc` for a general pair of curves. The phase
offset `t` ranges over `|t| ≤ T`, and each curve is given by models of its two
ends and its 16 coefficients. The instance used is the early pair of the Nine
frame, on a box of phases `z = zc + t`. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor

/-- Models of one curve on any domain: its left end, right end and coefficients. -/
structure CurveM where
    a : Dom → TM
    b : Dom → TM
    co : ℕ → Dom → TM

def uDT (T : ℕ) : Dom := ⟨Bn / 16, T, 10⟩

/-- The shifted signal `α` on `u`-cell `k` of the curve `M`. -/
def alCellG (T : ℕ) (M : CurveM) (x0 : TM) (cX : ℤ) (k : ℕ) : TM :=
    let X := neg (var (ucOf k))
    addc (sub (neg (chebSum (uDT T) X (fun j => M.co j (uDT T)) 16 0 one X zeroT)) x0) (-cX)

/-- The band weight `e` on `u`-cell `k` of the curve `M`. -/
def eTG (T : ℕ) (M : CurveM) (x0 : TM) (cX rX : ℤ) (k : ℕ) : TM :=
    let d := uDT T
    let al := alCellG T M x0 cX k
    let a := M.a d
    let b := M.b d
    let mid := mul d (add a b) (cst (Bn / 2) 0)
    let half := mul d (sub b a) (cst (Bn / 2) 0)
    let x := add mid (mul d half (var (ucOf k)))
    let arg := mul d (addc (mul d x x) (-(rX * rX / Bn))) (ivc (-(Bn / 50 : ℕ) - 1) (-(Bn / 50 : ℕ)))
    let w := mul d (expT d 16 arg) half
    mul d (expT d 16 (mul d (mul d al al) (cst (-(Bn / 2 : ℕ)) 0))) w

def bandCellG (T : ℕ) (M : CurveM) (x0 : TM) (cX rX : ℤ) (k : ℕ) : List TM :=
    moms (uDT T) 4 (alCellG T M x0 cX k) (NS + 1) (eTG T M x0 cX rX k)

def x0SG (co : ℕ → TM) : ℕ → ℕ → TM → TM
    | 0, _, acc => acc
    | n + 1, j, acc => x0SG co n (j + 1) (sub acc (co j))

/-- The signal at the left end of the curve `M`. -/
def x0G (T : ℕ) (M : CurveM) : TM := x0SG (fun j => M.co j (uDT T)) 16 0 zeroT

def bandG (T : ℕ) (M : CurveM) (x0 : TM) (cX rX : ℤ) : List TM :=
    (List.range 16).foldl (fun acc k => addLists acc (bandCellG T M x0 cX rX k)) []

def amaxG (T : ℕ) (M : CurveM) (x0 : TM) (cX : ℤ) : ℕ :=
    (List.range 16).foldl (fun m k => max m (rng (uDT T) (alCellG T M x0 cX k))) 0

/-! ### The `y` cells -/

/-- The phase range and the centres of the two bands. -/
structure Par where
    T : ℕ
    cA : ℤ
    cB : ℤ

def cellDG (T s : ℕ) : Dom := ⟨Bn / 2 ^ s, T, 8⟩

def gTG (P : Par) (Bd : Bands) (s : ℕ) (wc : ℤ) : TM :=
    let d := cellDG P.T s
    let lam := P.cB - P.cA
    let sA0 := series d s Bd.nA Bd.aA (wc - P.cA) 0
    let sA1 := series d s Bd.nA Bd.aA (wc - P.cA) 1
    let sB0 := series d s Bd.nB Bd.aB (wc - P.cB) 0
    let sB1 := series d s Bd.nB Bd.aB (wc - P.cB) 1
    let lw := lam * wc / Bn
    let lo := Bd.kLo + lw
    let hi := Bd.kHi + lw + 1
    if hi ≤ 0 then
        let R := mul d (expT d 16 ⟨[(0, 0), (lam, 0)], 0, 0, true⟩) (ivc (expLo lo) (expHi hi))
        let num := add sA1 (mul d R (add (mul d sB0 (cst lam 0)) sB1))
        let den := add sA0 (mul d R sB0)
        addc (mul d num (invT d 24 den)) P.cA
    else
        let R := mul d (expT d 16 ⟨[(0, 0), (-lam, 0)], 0, 0, true⟩) (ivc (expLo (-hi)) (expHi (-lo)))
        let num := add sB1 (mul d R (add (mul d sA0 (cst (-lam) 0)) sA1))
        let den := add sB0 (mul d R sA0)
        addc (mul d num (invT d 24 den)) P.cB

def phTG (T s : ℕ) (wc : ℤ) : TM :=
    expT (cellDG T s) 16 (add (cst (-(wc * wc) / (2 * Bn)) 1)
        ⟨[(0, 0), (-wc, 0), (-(Bn / 2 : ℕ), 0)], 0, 0, true⟩)

/-- One cell `|v| ≤ 2^-s` around `w = F wc`: the model of `∫ ĝ² φ`. -/
def cellG (P : Par) (Bd : Bands) (s : ℕ) (wc : ℤ) : TM :=
    let d := cellDG P.T s
    let g := gTG P Bd s wc
    intT s (mul d (mul d (mul d g g) (phTG P.T s wc)) (ivc 7359186146747302452 7359186146747302453))

def totalG (P : Par) (Bd : Bands) : TM :=
    cellList.foldl (fun acc sw => add acc (cellG P Bd sw.1 sw.2)) zeroT

/-! ### The Nine frame on a box of phases -/

/-- The phase `z = F zc + t`. -/
def zT (zc : ℤ) : TM := ⟨[(zc, Bn)], 0, 0, true⟩

/-- `Nine.eval c (F zc + t)` as a model in `t`. -/
def nineT (d : Dom) (zc : ℤ) (c : Fin 10 → ℤ) : TM :=
    chebSum d (zT zc) (fun j => if h : j < 10 then cst (c ⟨j, h⟩ * Bn / 10 ^ 14) 1 else zeroT)
        10 0 one (zT zc) zeroT

/-- The left curve `i` of the Nine frame at the phase `F zc + t`. -/
def nineM (zc : ℤ) (i : Fin 5) : CurveM where
    a d := neg (nineT d zc (Cal.Nine.edges i))
    b d := neg (nineT d zc (Cal.Nine.edges (i - 1)))
    co j d := if h : j < 16 then nineT d zc (Cal.Nine.curves i ⟨j, h⟩) else zeroT

def cA9 : ℤ := 2213609288845146193
def cB9 : ℤ := 141025358443509522104

/-! ### The seven boxes of the early pair

Box `b` covers the phases `z = zcE b + t` with `|t| ≤ TE b`: the boxes are
`[-1/8, 1/8]`, `±[1/8, 3/8]`, `±[3/8, 7/8]` and `±[7/8, 1]`. -/

def zcE : ℕ → ℤ
    | 1 => 4611686018427387904
    | 2 => 11529215046068469760
    | 3 => 17293822569102704640
    | 4 => -4611686018427387904
    | 5 => -11529215046068469760
    | 6 => -17293822569102704640
    | _ => 0

def TE : ℕ → ℕ
    | 2 => 4611686018427387904
    | 5 => 4611686018427387904
    | 3 => 1152921504606846976
    | 6 => 1152921504606846976
    | _ => 2305843009213693952

def MAE (b : ℕ) : CurveM := nineM (zcE b) 4
def MBE (b : ℕ) : CurveM := nineM (zcE b) 3
def x0E (b : ℕ) : TM := x0G (TE b) (MAE b)
def PE (b : ℕ) : Par := ⟨TE b, cA9, cB9⟩

/-- The positivity check of the half-width of a curve model. -/
def halfOK (T : ℕ) (M : CurveM) : Bool :=
    let X := sub (M.b (uDT T)) (M.a (uDT T))
    let m := (X.c.headD (0, 0)).1
    X.ok && decide ((rng (uDT T) (sub X (cst m 0)) : ℤ) < m)

end Witsenhausen.Anchor.Discharge.EndsTM
