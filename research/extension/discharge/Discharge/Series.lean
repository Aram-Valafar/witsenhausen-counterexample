import Discharge.Linear

/-! Two-sided bounds for Q near 0, from the series Φ(x) − 1/2 = φ(x)·Σ x^(2n+1)/(2n+1)!!.

Let S be a partial sum, as a coefficient list. Then S' − x·S = 1 − c·x^m, with
c = 1/(2N+1)!! and m = 2N + 2. So G = 1/2 − Q − φ·S has G(0) = 0 and
G' = c·x^m·φ(x), which lies in [0, c·x^m·φ(0)]. Integrating from 0 gives
1/2 − φ(x)S(x) − φ(0)·c·x^(m+1)/(m+1) ≤ Q(x) ≤ 1/2 − φ(x)S(x) for x ≥ 0.

The continued fractions of `Tail.lean` converge slowly below t ≈ 2; this series
converges fast there. -/

namespace Witsenhausen.Anchor.Discharge

open Real

theorem phi_le_zero (x : ℝ) : phi x ≤ phi 0 := by
    rw [phi_exp x]
    exact mul_le_of_le_one_right (phi_pos 0).le (exp_le_one_iff.mpr (by nlinarith))

theorem series_bounds {S : List ℝ} {c x : ℝ} {m : ℕ} (hx : 0 ≤ x) (hc : 0 ≤ c)
        (hS0 : pe S 0 = 0) (hid : ∀ y, pe (pd S) y - y * pe S y = 1 - c * y^m) :
        Q x ≤ 1/2 - phi x * pe S x ∧
            1/2 - phi x * pe S x - phi 0 * c * x^(m+1)/(m+1) ≤ Q x := by
    have hG : ∀ y, HasDerivAt (fun y => 1/2 - Q y - phi y * pe S y) (c * y^m * phi y) y := by
        intro y
        have := ((hasDerivAt_Q y).const_sub (1/2)).sub ((hasDerivAt_phi y).mul (hasDerivAt_pe S y))
        convert this using 1
        rw [show pe (pd S) y = 1 - c*y^m + y * pe S y by linarith [hid y]]
        ring
    have G0 : 1/2 - Q 0 - phi 0 * pe S 0 = 0 := by rw [Q_zero, hS0]; ring
    constructor
    · have := le_of_deriv_Icc hx (fun y _ _ => hG y)
          (fun y hy _ => mul_nonneg (mul_nonneg hc (pow_nonneg hy m)) (phi_pos y).le)
      simp only at this
      linarith
    · have m1 : (0:ℝ) < m + 1 := by positivity
      have hH : ∀ y, HasDerivAt (fun y => phi 0 * c * y^(m+1)/(m+1) - (1/2 - Q y - phi y * pe S y))
              (phi 0 * c * y^m - c * y^m * phi y) y := by
          intro y
          have := ((((hasDerivAt_pow (m+1) y).const_mul (phi 0 * c)).div_const ((m:ℝ)+1))).sub (hG y)
          convert this using 1
          rw [Nat.add_sub_cancel]
          push_cast
          field_simp
      have := le_of_deriv_Icc hx (fun y _ _ => hH y) (fun y hy _ => by
          have := mul_le_mul_of_nonneg_left (phi_le_zero y) (mul_nonneg hc (pow_nonneg hy m))
          linarith)
      simp only [G0, ne_eq, Nat.add_eq_zero_iff, one_ne_zero, and_false, not_false_eq_true,
          zero_pow, mul_zero, zero_div, sub_zero] at this
      linarith

/-- `phi 0` to sixteen digits, from Mathlib's twenty-digit bounds on π. -/
theorem phi_zero_lt16 : phi 0 < 0.3989422804014327 := by
    rw [phi_zero_eq]
    have h : (2.5066282746310004:ℝ) < √(2*Real.pi) := by
        rw [Real.lt_sqrt (by norm_num)]
        nlinarith [Real.pi_gt_d20]
    rw [inv_lt_comm₀ (by positivity) (by norm_num)]
    exact lt_trans (by norm_num) h

theorem phi_zero_gt16 : 0.3989422804014326 < phi 0 := by
    rw [phi_zero_eq]
    have h : √(2*Real.pi) < 2.5066282746310007 := by
        rw [Real.sqrt_lt (by positivity) (by norm_num)]
        nlinarith [Real.pi_lt_d20]
    rw [lt_inv_comm₀ (by norm_num) (by positivity)]
    exact lt_trans h (by norm_num)

theorem lin_le_phi16 {t E : ℝ} (h : E ≤ exp (-(t^2/2))) (hE : 0 ≤ E) :
        0.3989422804014326 * E ≤ phi t := by
    rw [phi_exp]
    exact mul_le_mul phi_zero_gt16.le h hE (phi_pos 0).le

theorem Q_le_series {S : List ℝ} {c x E U : ℝ} {m : ℕ} (hx : 0 ≤ x) (hc : 0 ≤ c)
        (hS0 : pe S 0 = 0) (hid : ∀ y, pe (pd S) y - y * pe S y = 1 - c * y^m)
        (hSx : 0 ≤ pe S x) (hE : E ≤ exp (-(x^2/2))) (hE0 : 0 ≤ E)
        (hU : 1/2 - 0.3989422804014326 * E * pe S x ≤ U) : Q x ≤ U := by
    have := (series_bounds hx hc hS0 hid).1
    have := mul_le_mul_of_nonneg_right (lin_le_phi16 hE hE0) hSx
    linarith

theorem le_Q_series {S : List ℝ} {c x E L : ℝ} {m : ℕ} (hx : 0 ≤ x) (hc : 0 ≤ c)
        (hS0 : pe S 0 = 0) (hid : ∀ y, pe (pd S) y - y * pe S y = 1 - c * y^m)
        (hSx : 0 ≤ pe S x) (hE : exp (-(x^2/2)) ≤ E)
        (hL : L ≤ 1/2 - 0.3989422804014327 * E * pe S x - 0.3989422804014327 * c * x^(m+1)/(m+1)) :
        L ≤ Q x := by
    have := (series_bounds hx hc hS0 hid).2
    have p : phi x ≤ 0.3989422804014327 * E := by
        rw [phi_exp]
        exact mul_le_mul phi_zero_lt16.le hE (exp_pos _).le (by norm_num)
    have a := mul_le_mul_of_nonneg_right p hSx
    have t : 0 ≤ c * x^(m+1)/(m+1) := by positivity
    have b := mul_le_mul_of_nonneg_right phi_zero_lt16.le t
    have e : phi 0 * c * x^(m+1)/(m+1) = phi 0 * (c * x^(m+1)/(m+1)) := by ring
    have e' : 0.3989422804014327 * c * x^(m+1)/(m+1) = 0.3989422804014327 * (c * x^(m+1)/(m+1)) := by ring
    linarith

end Witsenhausen.Anchor.Discharge
