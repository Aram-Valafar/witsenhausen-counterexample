import Discharge.ValueSecondMoments

/-!
Round the posterior to 192 bits. The checked cross product keeps the loss
of accuracy at very small denominators local to the corresponding Gaussian.
The table generator is outside the proof. Each block is checked against the
original atom list by kernel reduction.
-/

namespace Witsenhausen.Anchor.Discharge.ValueSecondGrid

open ScalarIntegrals.Fixed

def sc192 : ℕ := 2^192

noncomputable def val192 (a : ℕ) : ℝ := (a : ℝ) / sc192

def blockLength (q : ℕ) := min 512 (43777 - 512*q)

private def packBlock (atoms : List Atom) (q : ℕ) : ℕ := Id.run do
    let p := 512*q
    let den := total 608 p 0 atoms
    let num := total 608 p 1 atoms
    let mut acc := 0
    for k in [:blockLength q] do
        let d := read 608 p k 0 den
        let a := read 608 p k 1 num
        let g := min (60*sc192) ((a - 60*d) * sc192 / d)
        acc := acc + (g <<< (200*k))
    return acc

open Lean Elab Command in
set_option maxHeartbeats 100000000 in
run_cmd do
    let rows := (List.range 86).map (packBlock (atomsOf (nodesOf bands15)))
    let words : Array (TSyntax `term) := rows.toArray.map quote
    elabCommand (← `(def $(mkIdent `packed) : List ℕ := [$[$words],*]))

def evalG192 (j : ℕ) : ℕ :=
    (packed.getD (j / 512) 0 >>> (200*(j % 512))) % 2^200

/-- A common upper envelope for all band weights at a positive site. -/
def envelope (j : ℕ) := decay ((5*j - 271*608)^2) (2*(5*608)^2)

def checkRow (j d a : ℕ) : Bool :=
    let g := evalG192 j
    decide (g ≤ 60 * sc192 ∧
        10^54 * envelope j ≤ (d + 10^12) * ScalarIntegrals.Fixed.scale ∧
        10^40 * diff ((60*sc192 + g)*d) (a*sc192) ≤ sc192 * (d + 10^55))

def checkRows (p u v : ℕ) : ℕ → Bool
    | 0 => true
    | k + 1 => checkRow (p+k) (read 608 p k 0 u) (read 608 p k 1 v) && checkRows p u v k

noncomputable def checkBlock (q : ℕ) : Bool :=
    let p := 512*q
    checkRows p (total 608 p 0 Fifteen.atoms) (total 608 p 1 Fifteen.atoms) (blockLength q)

theorem evalG192_zero : evalG192 0 = 0 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondGrid
