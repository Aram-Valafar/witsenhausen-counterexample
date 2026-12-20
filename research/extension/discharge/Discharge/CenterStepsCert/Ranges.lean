import Discharge.CenterStepsCert.Read

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CenterTable

def RangeOK (f : ℕ → Bool) (lo hi : ℕ) := ∀ k, lo ≤ k → k < hi → f k = true

theorem join {f : ℕ → Bool} {lo hi : ℕ} (m : ℕ)
        (l : RangeOK f lo m) (r : RangeOK f m hi) : RangeOK f lo hi := by
    intro k a b
    by_cases h : k < m
    · exact l k a h
    exact r k (by omega) b

theorem block {f : ℕ → Bool} {lo hi : ℕ}
        (h : every (fun k => f (Nat.add lo k)) (Nat.sub hi lo) = true) : RangeOK f lo hi := by
    intro k a b
    have e := every_spec h (k-lo) (by change k-lo < hi-lo; omega)
    rwa [show Nat.add lo (k-lo) = k by change lo + (k-lo) = k; omega] at e

/-- Each block gets a separate kernel reduction, releasing the cache between
blocks. The bounding interval is inferred from the expected type. -/
syntax "checkRange% " num num num : term

macro_rules
| `(checkRange% $lo:num $hi:num $width:num) => do
    let a := lo.getNat
    let b := hi.getNat
    if b ≤ a + width.getNat then
        `(block (by decide +kernel))
    else
        let mid := Lean.Syntax.mkNumLit (toString ((a+b)/2))
        `(join $mid (checkRange% $lo $mid $width) (checkRange% $mid $hi $width))

noncomputable section

def pricesAt (Q : NatTree) (d k : ℕ) :=
    checkPrice Q d (Nat.div k 12) (Nat.mod k 12)

def bandsAt (Q : NatTree) (d k : ℕ) :=
    checkBand Q d (Nat.div k 29) (Nat.mod k 29)

def Verified (d : ℕ) : Prop :=
    ∃ Q : NatTree, RangeOK (pricesAt Q d) 0 144 ∧ RangeOK (bandsAt Q d) 0 841

def sumAt (kind idx : ℕ) :=
    checkTotal (Nat.ble 3 kind) (Nat.mod kind 3) idx

def rowAt (idx : ℕ) :=
    checkRow (Nat.div idx 2) (Nat.beq (Nat.mod idx 2) 1)

end
end Witsenhausen.Anchor.Discharge.CenterStepsCert
