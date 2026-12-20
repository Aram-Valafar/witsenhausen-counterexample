import Discharge.ShapeCert.Trials.ReadFee

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

set_option maxRecDepth 16384
set_option maxHeartbeats 5000000

private def inactive (i : ℕ) := decide
    (factors.sites (i + 700) = 0 ∧ factors.sites (-(i + 700)) = 0)

private theorem tails : Gauss.checkBlock inactive 9 0 = true := by decide +kernel

private theorem outside {j : ℤ} (l : 700 ≤ |j|) (u : |j| ≤ 1100) :
        factors.sites j = 0 := by
    let i := j.natAbs - 700
    have s : (j.natAbs : ℤ) = |j| := Int.natCast_natAbs _
    have h := Gauss.block_ok (i := i) tails (Nat.zero_le _) (by unfold i; omega)
    simp only [inactive, decide_eq_true_eq] at h
    rcases show j = ↑i + 700 ∨ j = -(↑i + 700) by unfold i; omega with r | r
    · rw [r]; exact h.1
    rw [r]; exact h.2

private theorem sum_shift (f : ℤ → ℤ) :
        sumSites (fun j => f (j+1)) - sumSites f = f 901 - f (-900) := by
    let g (i : ℕ) := f (i+1) - f (-i)
    have eq (i : ℕ) :
            f (↑i+1+1) + f (-(↑i+1)+1) - (f (↑i+1)+f (-(↑i+1))) = g (i+1) - g i := by
        unfold g
        push_cast
        rw [show -((i : ℤ)+1)+1 = -(i : ℤ) by ring]
        ring
    simp only [sumSites, add_sub_add_comm (f (0+1)), ← Finset.sum_sub_distrib, eq]
    rw [Fin.sum_univ_eq_sum_range (fun i => g (i+1)-g i) 900, Finset.sum_range_sub]
    norm_num [g]

private theorem slide {z : ℤ} (l : -200 ≤ z) (h : z < 200) :
        accumulate factors (z+1) leading = accumulate factors z leading := by
    let f (j : ℤ) := factors.sites (j-(z+1)) * (2 ^ 256 : ℤ)
    have a : f 901 = 0 := by
        unfold f
        rw [outside (j := 901-(z+1)) (by rw [abs_of_nonneg (by omega)]; omega)
            (by rw [abs_le]; omega), zero_mul]
    have b : f (-900) = 0 := by
        unfold f
        rw [outside (by rw [abs_of_neg (by omega)]; omega) (by rw [abs_le]; omega), zero_mul]
    have u := sum_shift f
    rw [a, b, sub_zero, sub_eq_zero] at u
    rw [accumulate, accumulate, Blocks.values_eq, Blocks.values_eq]
    simp only [f, add_sub_add_right_eq_sub] at u
    exact u.symm

def principal := accumulate factors 0 leading

theorem leading_eq {z : ℤ} (h : |z| ≤ 200) :
        accumulate factors z leading = principal := by
    have c (m : ℕ) (hm : m ≤ 400) :
            accumulate factors (m-200) leading = accumulate factors (-200) leading := by
        induction m with
        | zero => rw [Nat.cast_zero, zero_sub]
        | succ m ih =>
            rw [Nat.cast_succ, show (m : ℤ) + 1 - 200 = (m-200)+1 by ring,
                slide (by omega) (by omega)]
            exact ih (by omega)
    rw [abs_le] at h
    have a := c (z + 200).toNat (by omega)
    have b := c 200 (by decide)
    rw [Int.toNat_of_nonneg (by omega), add_sub_cancel_right] at a
    norm_num only [Nat.cast_ofNat, sub_self] at b
    exact a.trans b.symm

def shared : ℤ := Debit.scalar (rateData% "Principal.bin") 0

theorem shared_ok : shared = principal := by decide +kernel

theorem reusable {z : ℤ} (h : |z| ≤ 200) : shared = accumulate factors z leading :=
    shared_ok.trans (leading_eq h).symm
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence