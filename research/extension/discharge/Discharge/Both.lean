import Discharge.Middle

/-! `CalibrationCells.tail.induction.concentration.pair.both`. With u = w − r/2,
φ(w)φ(w−r)/φ(0) = φ(0)e^{−r²/4}e^{−u²}, and the rate is 0.99991 for u ≥ 0 and
at least 0.94 on (−1, 0]. So the integral is at least
r²e^{−r²/4}φ(0)(0.99991²·√π/2 + 0.94²·26/35) ≥ 0.6153·r²e^{−r²/4}, using
e^{−u²} ≥ 1 − u² + u⁴/2 − u⁶/6 on (−1, 0]. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Real Set Filter

theorem both_eq (r w : ℝ) : Past.both r w =
        phi 0 * exp (-(r^2/4)) * (r * Past.rate r w)^2 * exp (-(w - r/2)^2) := by
    unfold Past.both
    rw [phi_exp w, phi_exp (w - r)]
    have p := (phi_pos 0).ne'
    have e : exp (-(w^2/2)) * exp (-((w-r)^2/2)) = exp (-(r^2/4)) * exp (-(w - r/2)^2) := by
        rw [← exp_add, ← exp_add]; ring_nf
    have c : phi 0 * exp (-(w^2/2)) * (phi 0 * exp (-((w-r)^2/2))) / phi 0 =
            phi 0 * (exp (-(w^2/2)) * exp (-((w-r)^2/2))) := by field_simp
    rw [c, e]
    ring

/-- ∫_{−1}^0 (1 − u² + u⁴/2 − u⁶/6) = 26/35. -/
theorem poly_integral : ∫ u in Ioc (-1:ℝ) 0, (1 - u^2 + u^4/2 - u^6/6) = 26/35 := by
    rw [← intervalIntegral.integral_of_le (by norm_num)]
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun u : ℝ => u - u^3/3 + u^5/10 - u^7/42) (f' := fun u => 1 - u^2 + u^4/2 - u^6/6)
        (a := -1) (b := 0)
        (fun u _ => by
            have := ((((hasDerivAt_id u).sub ((hasDerivAt_pow 3 u).div_const 3)).add
                ((hasDerivAt_pow 5 u).div_const 10)).sub ((hasDerivAt_pow 7 u).div_const 42))
            exact this.congr_deriv (by
                rw [show (3:ℕ) - 1 = 2 from rfl, show (5:ℕ) - 1 = 4 from rfl,
                    show (7:ℕ) - 1 = 6 from rfl]; push_cast; ring))
        ((by fun_prop : Continuous fun u : ℝ => 1 - u^2 + u^4/2 - u^6/6).intervalIntegrable _ _)
    rw [this]
    norm_num

theorem half_sqrt_pi : 0.353553 ≤ phi 0 * (√(π / 1) / 2) := by
    rw [phi_zero_eq, div_one, sqrt_mul (by norm_num : (0:ℝ) ≤ 2)]
    have hp : 0 < √π := sqrt_pos.2 pi_pos
    have h2 : √2 < 1.414214 := by
        rw [sqrt_lt' (by norm_num)]; norm_num
    have h20 : 0 < √2 := sqrt_pos.2 (by norm_num)
    rw [mul_inv, show (√2)⁻¹ * (√π)⁻¹ * (√π / 2) = (√2)⁻¹ / 2 by field_simp]
    rw [le_div_iff₀ (by norm_num), le_inv_comm₀ (by norm_num) h20]
    linarith

theorem pair_both : ∀ r : ℝ, 0 ≤ r → ENNReal.ofReal (Past.Q r) ≤
        ∫⁻ w, ENNReal.ofReal (Past.both r w) := by
    intro r hr
    set A := phi 0 * exp (-(r^2/4)) * r^2 with hA
    have A0 : 0 ≤ A := by have := (phi_pos 0).le; positivity
    let f₁ : ℝ → ℝ := fun u => A * 0.99991^2 * exp (-1 * u^2)
    let f₂ : ℝ → ℝ := fun u => A * 0.94^2 * (1 - u^2 + u^4/2 - u^6/6)
    have p2 : ∀ u ∈ Ioc (-1:ℝ) 0, 0 ≤ 1 - u^2 + u^4/2 - u^6/6 := fun u hu => by
        have a : u^2 ≤ 1 := by nlinarith [hu.1, hu.2]
        nlinarith [sq_nonneg u, sq_nonneg (u^2), mul_nonneg (sq_nonneg u) (sq_nonneg (u^2))]
    -- pointwise lower bound after the shift w = u + r/2
    have pt : ∀ u, (Ioi (0:ℝ)).indicator (fun u => ENNReal.ofReal (f₁ u)) u +
            (Ioc (-1:ℝ) 0).indicator (fun u => ENNReal.ofReal (f₂ u)) u ≤
            ENNReal.ofReal (Past.both r (u + r/2)) := by
        intro u
        rw [both_eq, show u + r/2 - r/2 = u by ring]
        unfold Past.rate
        by_cases h1 : u ∈ Ioi (0:ℝ)
        · have h2 : u ∉ Ioc (-1:ℝ) 0 := fun h => absurd h.2 (not_le.2 h1)
          rw [indicator_of_mem h1, indicator_of_notMem h2, add_zero]
          rw [if_neg (by linarith [h1.out]), if_neg (by linarith [h1.out])]
          exact ENNReal.ofReal_le_ofReal (le_of_eq (by simp only [f₁, hA]; ring_nf))
        by_cases h2 : u ∈ Ioc (-1:ℝ) 0
        · rw [indicator_of_notMem h1, indicator_of_mem h2, zero_add]
          apply ENNReal.ofReal_le_ofReal
          have e := exp_neg_ge3 (sq_nonneg u)
          have e' : 1 - u^2 + u^4/2 - u^6/6 ≤ exp (-u^2) := by
              convert e using 1; ring_nf
          have rt : (0.94:ℝ)^2 ≤ (if u + r/2 < r/2-1 then 0 else if u + r/2 < r/2 then 0.94
                  else 0.99991)^2 := by
              rw [if_neg (by linarith [h2.1])]
              split_ifs <;> norm_num
          have q := p2 u h2
          simp only [f₂]
          calc A * 0.94^2 * (1 - u^2 + u^4/2 - u^6/6)
              ≤ A * (if u + r/2 < r/2-1 then 0 else if u + r/2 < r/2 then 0.94
                  else 0.99991)^2 * exp (-u^2) := by
                apply mul_le_mul (mul_le_mul_of_nonneg_left rt A0) e' q
                exact mul_nonneg A0 (sq_nonneg _)
            _ = _ := by rw [hA]; ring
        · rw [indicator_of_notMem h1, indicator_of_notMem h2, zero_add]
          exact zero_le _
    have m₁ : Measurable fun u => ENNReal.ofReal (f₁ u) := by
        apply ENNReal.measurable_ofReal.comp; fun_prop
    rw [← lintegral_add_right_eq_self (μ := volume) _ (r/2)]
    refine le_trans ?_ (lintegral_mono pt)
    rw [lintegral_add_left (m₁.indicator measurableSet_Ioi), lintegral_indicator measurableSet_Ioi,
        lintegral_indicator measurableSet_Ioc]
    have i₁ : Integrable f₁ (volume.restrict (Ioi 0)) :=
        ((integrable_exp_neg_mul_sq (b := 1) one_pos).const_mul (A * 0.99991^2)).integrableOn
    have i₂ : Integrable f₂ (volume.restrict (Ioc (-1) 0)) :=
        (Continuous.integrableOn_Ioc (by fun_prop))
    rw [← ofReal_integral_eq_lintegral_ofReal i₁ (Eventually.of_forall fun u => by
            simp only [f₁]; positivity),
        ← ofReal_integral_eq_lintegral_ofReal i₂ ((ae_restrict_iff' measurableSet_Ioc).2
            (Eventually.of_forall fun u hu => mul_nonneg (by positivity) (p2 u hu))),
        ← ENNReal.ofReal_add (integral_nonneg fun u => by simp only [f₁]; positivity)
            (setIntegral_nonneg measurableSet_Ioc fun u hu => mul_nonneg (by positivity) (p2 u hu))]
    apply ENNReal.ofReal_le_ofReal
    simp only [f₁]
    rw [integral_const_mul, integral_gaussian_Ioi, integral_const_mul, poly_integral]
    have h := half_sqrt_pi
    have p0 := phi_zero_gt
    have hA' : 0 ≤ exp (-(r^2/4)) * r^2 := by positivity
    unfold Past.Q
    rw [hA]
    rw [show -(r^2)/4 = -(r^2/4) by ring]
    nlinarith [mul_le_mul_of_nonneg_left h hA', mul_le_mul_of_nonneg_left p0.le hA']

end Witsenhausen.Anchor.Discharge
