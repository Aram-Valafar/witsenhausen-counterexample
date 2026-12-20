import Discharge.ShapeCert.Trials.Lookup

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape

namespace Blocks

/-- Balanced reductions allow checking independent blocks while keeping
a single mathematical sum bins the original index type. -/
def reduce (f : ℕ → ℤ) : ℕ → ℕ → ℤ
    | 0, i => f i
    | k + 1, i => reduce f k i + reduce f k (i + 2 ^ k)

theorem reduce_eq (f : ℕ → ℤ) (k i : ℕ) :
        reduce f k i = ∑ j ∈ Finset.range (2 ^ k), f (i + j) := by
    induction k generalizing i with
    | zero => simp [reduce]
    | succ k ih =>
        rw [reduce, pow_succ, mul_two, Finset.sum_range_add, ih, ih]
        simp only [add_assoc]

def sum (f : ℕ → ℤ) (n k : ℕ) :=
    reduce (fun i => if i < n then f i else 0) k 0

theorem sum_eq {n k : ℕ} (h : n ≤ 2 ^ k) (f : ℕ → ℤ) :
        sum f n k = ∑ i : Fin n, f i.val := by
    rw [sum, reduce_eq, Fin.sum_univ_eq_sum_range]
    simp only [zero_add]
    conv => lhs; rw [← Nat.add_sub_of_le h, Finset.sum_range_add]
    have t (i : ℕ) : ¬ n + i < n := by omega
    simp only [if_neg (t _), Finset.sum_const_zero, add_zero]
    apply Finset.sum_congr rfl
    exact fun _ hi => if_pos (Finset.mem_range.mp hi)

def index (i : ℕ) : Bin := ⟨i % 1024, Nat.mod_lt _ (by decide)⟩

theorem index_val (i : Bin) : index i.val = i :=
    Fin.ext (Nat.mod_eq_of_lt i.isLt)

def bins (f : Bin → ℤ) := reduce (fun i => f (index i)) 10 0

theorem bins_eq (f : Bin → ℤ) : bins f = ∑ i, f i := by
    rw [bins, reduce_eq]
    simp only [zero_add]
    have e := Fin.sum_univ_eq_sum_range (fun i => f (index i)) 1024
    simpa only [index_val] using e.symm

def values (f : ℤ → ℤ) :=
    f 0 + sum (fun i => f (i + 1) + f (-(i + 1))) 900 10

theorem values_eq (f : ℤ → ℤ) : values f = sumSites f := by
    rw [values, sum_eq (by decide)]
    rfl

def verify (p : Bin → Bool) :=
    Gauss.checkBlock (fun i => p (index i)) 10 0

theorem verify_ok {p : Bin → Bool} (h : verify p = true) (i : Bin) : p i = true := by
    have e := Gauss.block_ok (test := fun i => p (index i)) (start := 0) (depth := 10)
        h (Nat.zero_le i.val) i.isLt
    simpa only [index_val] using e

def grid (p : ℤ → Bool) :=
    p 0 && Gauss.checkBlock
        (fun i => if i < 900 then p (i + 1) && p (-(i + 1)) else true) 10 0

theorem grid_ok {p : ℤ → Bool} (h : grid p = true) (j : ℤ) (hj : |j| ≤ 900) :
        p j = true := by
    rw [grid, Bool.and_eq_true] at h
    by_cases hz : j = 0
    · exact hz ▸ h.1
    let i := j.natAbs - 1
    rw [abs_le] at hj
    have hi : i < 900 := by unfold i; omega
    have e := Gauss.block_ok (i := i) h.2 (Nat.zero_le _) (by omega)
    simp only [if_pos hi, Bool.and_eq_true] at e
    rcases show j = ↑i + 1 ∨ j = -(↑i + 1) by unfold i; omega with u | u
    · exact u ▸ e.1
    exact u ▸ e.2

end Blocks

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed