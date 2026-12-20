import Discharge.EndsTM
import AnchorReference

/-! The model computation for the final lower endpoint risk. The phase
variable of the models is `z = 200 · outward θ true`, with `|z| ≤ Z0`. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor

def Z0 : ℕ := 620456236919220769

/-- `phasePoly c z` as a model in `z`. -/
def zpoly (c : Fin 6 → ℤ) : TM :=
    let m0 := c 0 - c 2 + c 4
    let m1 := c 1 - 3 * c 3 + 5 * c 5
    let m2 := 2 * c 2 - 8 * c 4
    let m3 := 4 * c 3 - 20 * c 5
    let m4 := 8 * c 4
    let m5 := 16 * c 5
    let P : ℤ := 10 ^ 15
    let e1 := 1 + cdivN (m2.natAbs * Z0) (10 ^ 15) + cdivN (m3.natAbs * Z0 ^ 2) (10 ^ 15 * Bn) +
        cdivN (m4.natAbs * Z0 ^ 3) (10 ^ 15 * Bn ^ 2) + cdivN (m5.natAbs * Z0 ^ 4) (10 ^ 15 * Bn ^ 3)
    ⟨[(m0 * Bn / P, m1 * Bn / P)], 1, e1, true⟩

def zeroT : TM := ⟨[], 0, 0, true⟩
def twoT : TM := cst (2 * Bn) 0

/-- `acc + ∑ co j · T_j` over the remaining `n` Chebyshev modes, with `a = T_j`, `b = T_{j+1}`. -/
def chebSum (d : Dom) (X : TM) (co : ℕ → TM) : ℕ → ℕ → TM → TM → TM → TM
    | 0, _, _, _, acc => acc
    | n + 1, j, a, b, acc =>
        chebSum d X co n (j + 1) b (sub (mul d (mul d X b) twoT) a) (add acc (mul d (co j) a))

def coef (i : Fin 6) (j : ℕ) : TM :=
    if h : j < 16 then zpoly (Reference.curves i ⟨j, h⟩) else zeroT

def moms (d : Dom) (s : ℕ) (al : TM) : ℕ → TM → List TM
    | 0, _ => []
    | n + 1, e => intT s e :: moms d s al n (mul d e al)

def addLists : List TM → List TM → List TM
    | [], l => l
    | a :: r, [] => a :: r
    | a :: r, b :: l => add a b :: addLists r l

def NS : ℕ := 24

def uD : Dom := ⟨Bn / 16, Z0, 10⟩

def ucOf (k : ℕ) : ℤ := -(Bn : ℤ) + (2 * k + 1) * (Bn / 16 : ℕ)

/-- The shifted signal `α` on `u`-cell `k` of the left curve `i`. -/
def alCell (i : Fin 6) (cX : ℤ) (x0 : TM) (k : ℕ) : TM :=
    let d := uD
    let X := neg (var (ucOf k))
    addc (sub (neg (chebSum d X (coef i) 16 0 one X zeroT)) x0) (-cX)

/-- Moments of one `u`-cell of the left curve `i`, shifted by `x0` and centred at `cX`. -/
def bandCell (i : Fin 6) (cX rX : ℤ) (x0 : TM) (k : ℕ) : List TM :=
    let d := uD
    let uc := ucOf k
    let al := alCell i cX x0 k
    let a := neg (zpoly (Reference.edges i))
    let b := neg (zpoly (Reference.edges (i - 1)))
    let mid := mul d (add a b) (cst (Bn / 2) 0)
    let half := mul d (sub b a) (cst (Bn / 2) 0)
    let x := add mid (mul d half (var uc))
    let arg := mul d (addc (mul d x x) (-(rX * rX / Bn))) (ivc (-(Bn / 50 : ℕ) - 1) (-(Bn / 50 : ℕ)))
    let w := mul d (expT d 16 arg) half
    let e := mul d (expT d 16 (mul d (mul d al al) (cst (-(Bn / 2 : ℕ)) 0))) w
    moms d 4 al (NS + 1) e

def x0S : ℕ → ℕ → TM → TM
    | 0, _, acc => acc
    | n + 1, j, acc => x0S n (j + 1) (sub acc (coef 5 j))

def x0T : TM := x0S 16 0 zeroT

def band (i : Fin 6) (cX rX : ℤ) : List TM :=
    (List.range 16).foldl (fun acc k => addLists acc (bandCell i cX rX x0T k)) []

def amax (i : Fin 6) (cX : ℤ) : ℕ :=
    (List.range 16).foldl (fun m k => max m (rng uD (alCell i cX x0T k))) 0

def cA : ℤ := 2398076729582241710
def cB : ℤ := 151263301404418323251

/-! ### The `y` cells -/

/-- `∑_{n<N} ω^n/n! ν_{n+j}` with `ω = F om + v`, by Horner's rule from the top. -/
def seriesH (d : Dom) (nus : List TM) (X : TM) (j : ℕ) : ℕ → TM → TM
    | 0, acc => acc
    | n + 1, acc => seriesH d nus X j n (add (nus.getD (n + j) zeroT) (mul d (mul d X acc) (recip (n + 1))))

/-- `(x^N / N!) · 2`, the `exp_bound'` remainder, for `2 x ≤ N + 1`. -/
def rhoN (x : ℕ) : ℕ := cdivN (x ^ NS * 2) (Bn ^ (NS - 1) * NS.factorial)

def series (d : Dom) (s : ℕ) (nus : List TM) (am : ℕ) (om : ℤ) (j : ℕ) : TM :=
    let X := var om
    let acc := seriesH d nus X j (NS - 1) (nus.getD (NS - 1 + j) zeroT)
    let oa := upN (om.natAbs + Bn / 2 ^ s) am
    let n0 := nus.getD 0 zeroT
    let R0 := upN (rhoN oa) (rng d n0)
    widen acc (if j = 0 then R0 else upN R0 am) 0 (decide (2 * oa ≤ (NS + 1) * Bn) && n0.ok)

structure Bands where
    nA : List TM
    aA : ℕ
    nB : List TM
    aB : ℕ
    kLo : ℤ
    kHi : ℤ

def lamI : ℤ := cB - cA

/-- One cell `|v| ≤ 2^-s` around `w = F wc`: the model of `∫ ĝ² φ`. -/
def cell (Bd : Bands) (s : ℕ) (wc : ℤ) : TM :=
    let d : Dom := ⟨Bn / 2 ^ s, Z0, 8⟩
    let sA0 := series d s Bd.nA Bd.aA (wc - cA) 0
    let sA1 := series d s Bd.nA Bd.aA (wc - cA) 1
    let sB0 := series d s Bd.nB Bd.aB (wc - cB) 0
    let sB1 := series d s Bd.nB Bd.aB (wc - cB) 1
    let lw := lamI * wc / Bn
    let lo := Bd.kLo + lw
    let hi := Bd.kHi + lw + 1
    let g : TM :=
        if hi ≤ 0 then
            let R := mul d (expT d 16 ⟨[(0, 0), (lamI, 0)], 0, 0, true⟩) (ivc (expLo lo) (expHi hi))
            let num := add sA1 (mul d R (add (mul d sB0 (cst lamI 0)) sB1))
            let den := add sA0 (mul d R sB0)
            addc (mul d num (invT d 24 den)) cA
        else
            let R := mul d (expT d 16 ⟨[(0, 0), (-lamI, 0)], 0, 0, true⟩) (ivc (expLo (-hi)) (expHi (-lo)))
            let num := add sB1 (mul d R (add (mul d sA0 (cst (-lamI) 0)) sA1))
            let den := add sB0 (mul d R sA0)
            addc (mul d num (invT d 24 den)) cB
    let ph := expT d 16 (add (cst (-(wc * wc) / (2 * Bn)) 1) ⟨[(0, 0), (-wc, 0), (-(Bn / 2 : ℕ), 0)], 0, 0, true⟩)
    intT s (mul d (mul d (mul d g g) ph) (ivc 7359186146747302452 7359186146747302453))

def cellList : List (ℕ × ℤ) :=
    let mk (a b : ℤ) (s : ℕ) : List (ℕ × ℤ) :=
        let h : ℤ := (Bn / 2 ^ s : ℕ)
        let n := ((b - a) * Bn / (2 * h)).toNat
        (List.range n).map fun k => (s, a * Bn + (2 * k + 1) * h)
    mk (-7) 2 5 ++ mk 2 4 7 ++ mk 4 7 5

def total (Bd : Bands) : TM :=
    cellList.foldl (fun acc sw => add acc (cell Bd sw.1 sw.2)) zeroT

end Witsenhausen.Anchor.Discharge.EndsTM
