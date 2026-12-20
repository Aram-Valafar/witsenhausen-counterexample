import Discharge.CenterTable.StartEnd
import Discharge.CenterTable.BoxBounds

/-! Bellman inequalities for the concrete center table. The check chooses a single
predecessor tag before testing all sixteen corner pairs. Table entries have offset 4·10¹²
in units of 2⁻⁴³. The link calculation retains six extra decimal places. -/

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CGrid CenterTable

def every (f : ℕ → Bool) : ℕ → Bool
    | 0 => true
    | n + 1 => f n && every f n

theorem every_spec {f : ℕ → Bool} {n : ℕ} (ok : every f n = true)
        (k : ℕ) (hk : k < n) : f k = true := by
    induction n with
    | zero => omega
    | succ n ih =>
        rw [every, Bool.and_eq_true] at ok
        rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hk) with rfl | h
        · exact ok.1
        exact ih ok.2 h

/-- Locate a candidate split in a half-open interval. The consumer checks the
endpoints, so soundness does not require any hypotheses on the search predicate. -/
def splitAt (f : ℕ → Bool) : ℕ → ℕ → ℕ → ℕ
    | 0, l, _ => l
    | n + 1, l, u =>
        if Nat.ble u l then l else
        let m := Nat.div (Nat.add l u) 2
        if f m then splitAt f n (Nat.add m 1) u else splitAt f n l m

def knot (i j p q : ℕ) : ℕ :=
    let a := rateFlat i p
    let b := rateFlat j q
    let w := Nat.mul 256 (min a b)
    splitAt (fun k => Nat.ble (Nat.mul (ratioKnotFlat (Nat.add k 1)) (max a b)) w) 6 0 43

def height (r x : ℕ) : ℕ :=
    if Nat.beq (Nat.mod x 2) 0 then rowLoFlat r else rowHiFlat r

end Witsenhausen.Anchor.Discharge.CenterStepsCert
