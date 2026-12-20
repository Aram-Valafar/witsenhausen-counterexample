import AnchorBand
import Discharge.Exp
import Mathlib.Analysis.Real.Pi.Bounds

/-! Closed comparisons of the standard normal density `phi`.

Each reduces to one inequality between a rational number and an exponential
at a rational point, using `phi x = phi 0 * exp (-x²/2)`. -/

namespace Witsenhausen.Anchor.Discharge

/-- `k * phi a < phi b` follows from a bound on a single exponential. -/
theorem phi_mul_lt {k a b : ℝ} (h : k < Real.exp ((a^2 - b^2)/2)) : k * phi a < phi b := by
    rw [phi_exp a, phi_exp b]
    have split : Real.exp (-(b^2/2)) = Real.exp ((a^2-b^2)/2) * Real.exp (-(a^2/2)) := by
        rw [← Real.exp_add]
        ring_nf
    rw [split]
    have w := mul_pos (phi_pos 0) (Real.exp_pos (-(a^2/2)))
    nlinarith [mul_lt_mul_of_pos_left h w]

/-- `MiddleCells.start`. The exponent is 0.9953125 and `exp` exceeds its
quadratic Taylor polynomial, which is above 2. -/
theorem middle_start : 2*phi (5.125-1.9) < phi (1.9+1) := by
    apply phi_mul_lt
    have q := Real.quadratic_le_exp_of_nonneg
        (show (0:ℝ) ≤ ((5.125-1.9)^2 - (1.9+1)^2)/2 by norm_num)
    have : (2:ℝ) < 1 + ((5.125-1.9)^2 - (1.9+1)^2)/2 +
        (((5.125-1.9)^2 - (1.9+1)^2)/2)^2/2 := by norm_num
    linarith

/-- `MiddleCells.stop`. The exponent exceeds 13 and `exp x ≥ x + 1`. -/
theorem middle_stop : 9*phi 5.125 < phi 0.5 := by
    apply phi_mul_lt
    have q := Real.add_one_le_exp ((5.125^2 - 0.5^2)/2)
    have : (9:ℝ) < (5.125^2 - 0.5^2)/2 + 1 := by norm_num
    linarith

/-- `phi a` in terms of `phi b`. -/
theorem phi_shift (a b : ℝ) : phi a = phi b * Real.exp ((b^2 - a^2)/2) := by
    rw [phi_exp a, phi_exp b, mul_assoc, ← Real.exp_add]
    ring_nf

/-- `α * phi a ≤ β * phi b * exp c` from one exponential bound. -/
theorem phi_cmp {α β a b c : ℝ} (h : α ≤ β * Real.exp ((a^2 - b^2)/2 + c)) :
        α * phi a ≤ β * phi b * Real.exp c := by
    have e : β * phi b * Real.exp c = phi a * (β * Real.exp ((a^2 - b^2)/2 + c)) := by
        rw [phi_shift a b]
        have : Real.exp c = Real.exp ((b^2 - a^2)/2) * Real.exp ((a^2 - b^2)/2 + c) := by
            rw [← Real.exp_add]
            ring_nf
        rw [this]
        ring
    rw [e, mul_comm α]
    exact mul_le_mul_of_nonneg_left h (phi_pos a).le

theorem phi_le_phi_exp {α a b c : ℝ} (h : α ≤ Real.exp ((a^2 - b^2)/2 + c)) :
        α * phi a ≤ phi b * Real.exp c := by
    have := phi_cmp (α := α) (β := 1) (a := a) (b := b) (c := c) (by rwa [one_mul])
    rwa [one_mul] at this

theorem phi_le_phi {α a b : ℝ} (h : α ≤ Real.exp ((a^2 - b^2)/2)) : α * phi a ≤ phi b := by
    have := phi_cmp (α := α) (β := 1) (a := a) (b := b) (c := 0) (by rwa [one_mul, add_zero])
    rwa [one_mul, Real.exp_zero, mul_one] at this

theorem phi_le_mul_phi {β a b : ℝ} (h : Real.exp ((b^2 - a^2)/2) ≤ β) : phi a ≤ β * phi b := by
    rw [phi_shift a b, mul_comm β]
    exact mul_le_mul_of_nonneg_left h (phi_pos b).le

theorem phi_zero_eq : phi 0 = (√(2*Real.pi))⁻¹ := by
    simp [phi, ProbabilityTheory.gaussianPDFReal]

/-- `phi 0 = 1/√(2π)` to nine digits. -/
theorem phi_zero_lt : phi 0 < 0.398942281 := by
    rw [phi_zero_eq]
    have h : (2.506628271:ℝ) < √(2*Real.pi) := by
        rw [Real.lt_sqrt (by norm_num)]
        nlinarith [Real.pi_gt_d20]
    rw [inv_lt_comm₀ (by positivity) (by norm_num)]
    exact lt_trans (by norm_num) h

theorem phi_zero_gt : 0.39894228 < phi 0 := by
    rw [phi_zero_eq]
    have h : √(2*Real.pi) < 2.506628276 := by
        rw [Real.sqrt_lt (by positivity) (by norm_num)]
        nlinarith [Real.pi_lt_d20]
    rw [lt_inv_comm₀ (by norm_num) (by positivity)]
    exact lt_trans h (by norm_num)

end Witsenhausen.Anchor.Discharge
