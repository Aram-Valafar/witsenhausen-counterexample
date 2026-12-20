import Batteries.Tactic.OpenPrivate
import Discharge.ValueSecondMatrix.SiteEval

/-! Monotonicity reduces the positivity check for positive exponentials to
one kernel computation at the largest allowed numerator. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Decay

open ValueFirstMatrix.NatKernel ValueFirstMatrix.SiteEval
open private taylor8 sqr64Dn from Discharge.ValueFirstMatrix.NatKernel

private theorem squaring_mono {x y : ℕ} (h : x ≤ y) (n : ℕ) :
    sqr64Dn x n ≤ sqr64Dn y n := by
  induction n with
  | zero => exact h
  | succ n ih =>
    simp only [sqr64Dn, Nat.shiftRight_eq_div_pow]
    exact Nat.div_le_div_right (Nat.mul_le_mul ih ih)

private def divisor (a d : ℕ) :=
  let a2 := a * a
  let a4 := a2 * a2
  taylor8 a d + (2 * (a4 * a4 * a) + 9 * d - 1) / (9 * d)

private theorem divisor_mono {a c : ℕ} (h : a ≤ c) (d : ℕ) :
    divisor a d ≤ divisor c d := by
  simp only [divisor, taylor8]
  gcongr

private theorem divisor_pos (a d : ℕ) (hd : 0 < d) : 0 < divisor a d := by
  simp only [divisor, taylor8]
  positivity

theorem decay_pos {a b : ℕ} (hb : 0 < b) (ha : a ≤ 20 * b)
    (h20 : 0 < decay64Dn (20 * b) b) : 0 < decay64Dn a b := by
  by_cases h : a = 0
  · subst a
    simp [decay64Dn, SC64]
  have hc : 20 * b ≠ 0 := by omega
  simp only [decay64Dn, beq_iff_eq, hc, h, if_false, if_neg (by omega : ¬50 * b ≤ 20 * b),
    if_neg (by omega : ¬50 * b ≤ a)] at h20 ⊢
  refine h20.trans_le (squaring_mono (Nat.div_le_div_left (divisor_mono ha _) (divisor_pos a _ ?_)) 10)
  rw [Nat.shiftLeft_eq]
  positivity

theorem half_up {zDn shift bk : ℕ} {z : ℝ} (hz : val64 zDn ≤ z)
    (hsmall : bk * SC64 - (1000 * mul64Dn zDn zDn + shift * SC64) ≤ 20 * DEN2000) :
    Real.exp ((bk : ℝ) / 2000 - (shift : ℝ) / 2000 - z ^ 2 / 2) ≤
      val64 (decayHalfShiftUp zDn shift bk) := by
  let num := 1000 * mul64Dn zDn zDn + shift * SC64
  let sub := bk * SC64
  have hz0 := val64_nonneg zDn
  have hz2 : val64 (mul64Dn zDn zDn) ≤ z ^ 2 := by
    rw [sq]
    exact (mul64Dn_le _ _).trans (mul_le_mul hz hz hz0 (hz0.trans hz))
  have he : (bk : ℝ) / 2000 - (shift : ℝ) / 2000 - z ^ 2 / 2 ≤
      ((sub : ℝ) - num) / (DEN2000 : ℝ) := by
    unfold sub num DEN2000
    norm_num [val64, SC64] at hz2 ⊢
    linarith
  have hd : 0 < DEN2000 := by decide
  change _ ≤ val64 (if num ≥ sub then decay64Up (num - sub) DEN2000
    else expPos64Up (sub - num) DEN2000)
  split_ifs with hs
  · refine (Real.exp_le_exp.mpr ?_).trans (decay64Up_ge _ _ hd)
    rw [Nat.cast_sub hs, ← neg_div, neg_sub]
    exact he
  · have hp : 0 < decay64Dn (sub - num) DEN2000 :=
      decay_pos hd hsmall (by decide +kernel)
    refine (Real.exp_le_exp.mpr ?_).trans (expPos64Up_ge hd hp)
    rw [Nat.cast_sub (not_le.mp hs).le]
    exact he

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Decay
