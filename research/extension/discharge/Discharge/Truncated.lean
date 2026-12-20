import Discharge.Normal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

/-! `GaussianCells.truncated`: the source law cut to an interval of length `L` has variance
at most `L²/12`, the variance of the uniform law there.

Fix the exponential law `g ∝ exp (l x)` with the source's mass on `[a, b]`, its mean `c` chosen by
the intermediate value theorem so that `c = -25 l`. Then `log (f/g)` is a downward parabola with
vertex `c`, so `((x-c)² - D) (f - g) ≤ 0` for a constant `D`, and the second moment of `f` about
`c` is at most that of `g`. The exponential law's variance is at most `L²/12` because
`2 (cosh t - 1) (1 - t²/12) ≤ t²`, termwise against a geometric series. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set intervalIntegral

theorem twelve_pow_le (n : ℕ) : 12^(n+1) ≤ 6 * (2*(n+1)).factorial := by
    induction n with
    | zero => decide
    | succ n ih =>
        have e : 2*(n+1+1) = (2*(n+1)+1)+1 := by ring
        have m : 12 ≤ (2*(n+1)+1+1)*(2*(n+1)+1) := by nlinarith
        rw [e, Nat.factorial_succ, Nat.factorial_succ, pow_succ]
        calc 12^(n+1)*12 ≤ 6*(2*(n+1)).factorial*12 := Nat.mul_le_mul_right _ ih
            _ ≤ 6*(2*(n+1)).factorial*((2*(n+1)+1+1)*(2*(n+1)+1)) := Nat.mul_le_mul_left _ m
            _ = _ := by ring

/-- `cosh t ≤ 1 + (t²/2)/(1 - t²/12)`, termwise against a geometric series. -/
theorem cosh_le_pade {t : ℝ} (h : t^2 < 12) : cosh t ≤ 6/(1 - t^2/12) - 5 := by
    have r0 : 0 ≤ t^2/12 := by positivity
    have r1 : t^2/12 < 1 := by linarith
    have g := ((hasSum_geometric_of_lt_one r0 r1).mul_left 6).sub (hasSum_ite_eq 0 (5:ℝ))
    refine (hasSum_le (fun n => ?_) (Real.hasSum_cosh t) g).trans_eq (by ring)
    rcases n with _ | n
    · norm_num
    · have c : (12:ℝ)^(n+1) ≤ 6 * ((2*(n+1)).factorial : ℝ) := by exact_mod_cast twelve_pow_le n
      have F0 : (0:ℝ) < (2*(n+1)).factorial := by exact_mod_cast Nat.factorial_pos _
      simp only [Nat.add_one_ne_zero, if_false, sub_zero]
      rw [pow_mul, div_pow, div_le_iff₀ F0]
      have e : 6*((t^2)^(n+1)/12^(n+1))*((2*(n+1)).factorial : ℝ)
          = (t^2)^(n+1) * (6*(2*(n+1)).factorial/12^(n+1)) := by ring
      rw [e]
      refine le_mul_of_one_le_right (by positivity) ?_
      rw [le_div_iff₀ (by positivity)]
      linarith

theorem cosh_var (t : ℝ) : 2*(cosh t - 1)*(1 - t^2/12) ≤ t^2 := by
    rcases lt_or_ge (t^2) 12 with h | h
    · have c := cosh_le_pade h
      set p := 1 - t^2/12 with hp
      have p0 : 0 < p := by linarith
      have h1 : cosh t * p ≤ 6 - 5*p := by
          have := mul_le_mul_of_nonneg_right c p0.le
          rwa [sub_mul, div_mul_cancel₀ _ p0.ne'] at this
      have e : 2*(cosh t - 1)*p = 2*(cosh t * p) - 2*p := by ring
      rw [e]
      linarith
    · have := Real.one_le_cosh t
      nlinarith

/-- With `E = exp t`: `(E-1)² - E t² ≤ (t²/12) (E-1)²`. -/
theorem exp_var_core (t : ℝ) :
        (exp t - 1)^2 - exp t * t^2 ≤ t^2/12 * (exp t - 1)^2 := by
    have E0 := exp_pos t
    have c : 2*(cosh t - 1) * exp t = (exp t - 1)^2 := by
        rw [cosh_eq, exp_neg]
        field_simp
        ring
    have := mul_le_mul_of_nonneg_right (cosh_var t) E0.le
    nlinarith

theorem exp_moments {l a b c : ℝ} (hl : l ≠ 0) :
        (∫ x in a..b, exp (l*x)) = (exp (l*b) - exp (l*a))/l ∧
        (∫ x in a..b, (x-c) * exp (l*x))
            = exp (l*b)*((b-c)/l - 1/l^2) - exp (l*a)*((a-c)/l - 1/l^2) ∧
        (∫ x in a..b, (x-c)^2 * exp (l*x))
            = exp (l*b)*((b-c)^2/l - 2*(b-c)/l^2 + 2/l^3)
                - exp (l*a)*((a-c)^2/l - 2*(a-c)/l^2 + 2/l^3) := by
    have e (x : ℝ) : HasDerivAt (fun x => exp (l*x)) (exp (l*x) * (l*1)) x :=
        ((hasDerivAt_id' x).const_mul l).exp
    have u (x : ℝ) : HasDerivAt (fun x => x - c) 1 x := (hasDerivAt_id' x).sub_const c
    refine ⟨?_, ?_, ?_⟩
    · have d (x : ℝ) : HasDerivAt (fun x => exp (l*x)/l) (exp (l*x)) x := by
          convert (e x).div_const l using 1
          field_simp
      rw [integral_eq_sub_of_hasDerivAt (fun x _ => d x) (Continuous.intervalIntegrable (by fun_prop) _ _)]
      ring
    · have d (x : ℝ) : HasDerivAt (fun x => exp (l*x)*((x-c)/l - 1/l^2)) ((x-c) * exp (l*x)) x := by
          convert (e x).mul (((u x).div_const l).sub_const (1/l^2)) using 1
          field_simp
          ring
      rw [integral_eq_sub_of_hasDerivAt (fun x _ => d x) (Continuous.intervalIntegrable (by fun_prop) _ _)]
    · have d (x : ℝ) : HasDerivAt (fun x => exp (l*x)*((x-c)*(x-c)/l - 2*(x-c)/l^2 + 2/l^3))
              ((x-c)^2 * exp (l*x)) x := by
          refine ((e x).mul (((((u x).mul (u x)).div_const l).sub
              (((u x).const_mul 2).div_const (l^2))).add_const (2/l^3))).congr_deriv ?_
          simp only [Pi.sub_apply, Pi.mul_apply]
          field_simp
          ring
      rw [integral_eq_sub_of_hasDerivAt (fun x _ => d x) (Continuous.intervalIntegrable (by fun_prop) _ _)]
      ring

/-- The law with density proportional to `exp (l x)` on `[a, b]` has variance at most
`(b-a)²/12`: its second moment about its mean `c` is at most `(b-a)²/12` times its mass. -/
theorem exp_var {l a b c : ℝ} (hab : a < b) (hc : ∫ x in a..b, (x - c) * exp (l*x) = 0) :
        ∫ x in a..b, (x - c)^2 * exp (l*x) ≤ (b-a)^2/12 * ∫ x in a..b, exp (l*x) := by
    rcases eq_or_ne l 0 with rfl | hl
    · simp only [zero_mul, exp_zero, mul_one] at hc ⊢
      rw [intervalIntegral.integral_comp_sub_right (fun x => x), integral_id] at hc
      rw [intervalIntegral.integral_comp_sub_right (fun x => x^2), integral_pow, integral_one]
      have m : (b-a)*(a+b-2*c) = 0 := by linarith
      have hc' : c = (a+b)/2 := by
          rcases mul_eq_zero.mp m with h | h
          · linarith
          · linarith
      subst hc'
      norm_num
      ring_nf
      rfl
    · have I0p : 0 < ∫ x in a..b, exp (l*x) :=
          intervalIntegral_pos_of_pos_on (Continuous.intervalIntegrable (by fun_prop) _ _)
              (fun x _ => exp_pos _) hab
      obtain ⟨m0, m1, m2⟩ := exp_moments (c := c) (a := a) (b := b) hl
      have hR : exp (l*b) = exp (l*a) * exp (l*(b-a)) := by rw [← exp_add]; ring_nf
      rw [hR] at m0 m1 m2
      have h0 : (∫ x in a..b, exp (l*x)) * l = exp (l*a) * (exp (l*(b-a)) - 1) := by
          rw [m0]; field_simp
      have id : (∫ x in a..b, (x - c)^2 * exp (l*x)) * (∫ x in a..b, exp (l*x)) * l^4
              = exp (l*a)^2 * ((exp (l*(b-a)) - 1)^2 - exp (l*(b-a)) * (l*(b-a))^2) := by
          have i : ((∫ x in a..b, (x - c)^2 * exp (l*x)) * (∫ x in a..b, exp (l*x))
                  - (∫ x in a..b, (x - c) * exp (l*x))^2) * l^4
              = exp (l*a)^2 * ((exp (l*(b-a)) - 1)^2 - exp (l*(b-a)) * (l*(b-a))^2) := by
              rw [m0, m1, m2]
              field_simp
              ring
          rw [hc] at i
          simpa using i
      have core := exp_var_core (l*(b-a))
      have l4 : 0 < l^4 := Even.pow_pos (by decide) hl
      have key : (∫ x in a..b, (x - c)^2 * exp (l*x)) * ((∫ x in a..b, exp (l*x)) * l^4)
              ≤ ((b-a)^2/12 * ∫ x in a..b, exp (l*x)) * ((∫ x in a..b, exp (l*x)) * l^4) := by
          calc _ = exp (l*a)^2 * ((exp (l*(b-a)) - 1)^2 - exp (l*(b-a)) * (l*(b-a))^2) := by
                  rw [← id]; ring
              _ ≤ exp (l*a)^2 * ((l*(b-a))^2/12 * (exp (l*(b-a)) - 1)^2) :=
                  mul_le_mul_of_nonneg_left core (sq_nonneg _)
              _ = _ := by
                  linear_combination (-(l^2*(b-a)^2/12)*(exp (l*a) * (exp (l*(b-a)) - 1)
                      + (∫ x in a..b, exp (l*x))*l)) * h0
      exact le_of_mul_le_mul_right key (mul_pos I0p l4)

/-- Where `log (f/g)` is above `-D/50`, `f > g`, and the parabola `r` is below `D`. -/
theorem cross_le {A B D r : ℝ} (hA : 0 < A) (hB : B = A * exp (D/50)) :
        (r - D) * (B * exp (-(r/50)) - A) ≤ 0 := by
    rw [hB, mul_assoc, ← exp_add]
    rcases le_total r D with h | h
    · have : 1 ≤ exp (D/50 + -(r/50)) := one_le_exp (by linarith)
      exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (by nlinarith)
    · have : exp (D/50 + -(r/50)) ≤ 1 := exp_le_one_iff.mpr (by linarith)
      exact mul_nonpos_of_nonneg_of_nonpos (by linarith) (by nlinarith)

theorem setIntegral_source (f : ℝ → ℝ) {s : Set ℝ} (hs : MeasurableSet s) :
        ∫ y in s, f y ∂source = ∫ y in s, gaussianPDFReal 0 25 y * f y := by
    rw [← MeasureTheory.integral_indicator hs, integral_gaussianReal_eq_integral_smul (by norm_num),
        ← MeasureTheory.integral_indicator hs]
    congr 1
    funext y
    simp only [indicator, smul_eq_mul]
    split_ifs <;> simp

theorem source_pdf_exp (x : ℝ) : gaussianPDFReal 0 25 x = phi 0 / 5 * exp (-(x^2/50)) := by
    rw [source_pdf, phi_exp, show -((5⁻¹*x)^2/2) = -(x^2/50) by ring]
    ring

/-- `GaussianCells.truncated` -/
theorem gaussian_truncated : ∀ a b : ℝ, a < b → ∃ c ∈ Ioo a b,
        (∫ x in Ioo a b, (x-c)^2 ∂source) ≤ source.real (Ioo a b)*(b-a)^2/12 := by
    intro a b hab
    have K0 : 0 < phi 0 / 5 := div_pos (phi_pos 0) (by norm_num)
    -- the exponential law's mean sits at the vertex `-25 l`
    have Fc : Continuous fun l : ℝ => ∫ x in a..b, (x + 25*l) * exp (l*x) :=
        continuous_parametric_intervalIntegral_of_continuous'
            (show Continuous (fun p : ℝ × ℝ => (p.2 + 25*p.1) * exp (p.1*p.2)) by fun_prop) a b
    have Fb : (∫ x in a..b, (x + 25*(-b/25)) * exp (-b/25*x)) < 0 := by
        have : (∫ x in a..b, (x + 25*(-b/25)) * exp (-b/25*x))
                = -∫ x in a..b, (b - x) * exp (-b/25*x) := by
            rw [← intervalIntegral.integral_neg]
            congr 1
            funext x
            ring
        rw [this, neg_lt_zero]
        exact intervalIntegral_pos_of_pos_on (Continuous.intervalIntegrable (by fun_prop) _ _)
            (fun x hx => mul_pos (by linarith [hx.2]) (exp_pos _)) hab
    have Fa : 0 < ∫ x in a..b, (x + 25*(-a/25)) * exp (-a/25*x) := by
        have : (∫ x in a..b, (x + 25*(-a/25)) * exp (-a/25*x))
                = ∫ x in a..b, (x - a) * exp (-a/25*x) := by
            congr 1
            funext x
            ring
        rw [this]
        exact intervalIntegral_pos_of_pos_on (Continuous.intervalIntegrable (by fun_prop) _ _)
            (fun x hx => mul_pos (by linarith [hx.1]) (exp_pos _)) hab
    obtain ⟨l, hl, hl0⟩ :=
        intermediate_value_Ioo (show -b/25 ≤ -a/25 by linarith) Fc.continuousOn ⟨Fb, Fa⟩
    obtain ⟨c, rfl⟩ : ∃ c, l = -c/25 := ⟨-25*l, by ring⟩
    refine ⟨c, ⟨by linarith [hl.2], by linarith [hl.1]⟩, ?_⟩
    have mean : ∫ x in a..b, (x - c) * exp (-c/25*x) = 0 := by
        rw [← hl0]
        congr 1
        funext x
        ring
    -- move to interval integrals against the density
    have lhs : ∫ x in Ioo a b, (x-c)^2 ∂source
            = ∫ x in a..b, phi 0 / 5 * exp (-(x^2/50)) * (x-c)^2 := by
        rw [setIntegral_source _ measurableSet_Ioo, intervalIntegral.integral_of_le hab.le,
            integral_Ioc_eq_integral_Ioo]
        congr 1
        funext x
        rw [source_pdf_exp]
    have mass : source.real (Ioo a b) = ∫ x in a..b, phi 0 / 5 * exp (-(x^2/50)) := by
        rw [source_real_eq, intervalIntegral.integral_of_le hab.le, integral_Ioc_eq_integral_Ioo]
        congr 1
        funext x
        exact source_pdf_exp x
    rw [lhs, mass]
    have M0 : 0 < ∫ x in a..b, phi 0 / 5 * exp (-(x^2/50)) :=
        intervalIntegral_pos_of_pos_on (Continuous.intervalIntegrable (by fun_prop) _ _)
            (fun x _ => mul_pos K0 (exp_pos _)) hab
    have G0 : 0 < ∫ x in a..b, exp (-c/25*x) :=
        intervalIntegral_pos_of_pos_on (Continuous.intervalIntegrable (by fun_prop) _ _)
            (fun x _ => exp_pos _) hab
    -- the exponential with the same mass
    obtain ⟨A, AG, A0⟩ : ∃ A, A * (∫ x in a..b, exp (-c/25*x))
            = (∫ x in a..b, phi 0 / 5 * exp (-(x^2/50))) ∧ 0 < A :=
        ⟨_, div_mul_cancel₀ _ G0.ne', div_pos M0 G0⟩
    obtain ⟨D, hD⟩ : ∃ D, phi 0 / 5 * exp (c^2/50) = A * exp (D/50) :=
        ⟨50 * log (phi 0 / 5 * exp (c^2/50) / A), by
            rw [show 50 * log (phi 0 / 5 * exp (c^2/50) / A) / 50
                = log (phi 0 / 5 * exp (c^2/50) / A) by ring,
                exp_log (div_pos (mul_pos K0 (exp_pos _)) A0)]
            field_simp⟩
    have pt (x : ℝ) : phi 0 / 5 * exp (-(x^2/50)) * (x-c)^2
            ≤ A * ((x-c)^2 * exp (-c/25*x))
                + D * (phi 0 / 5 * exp (-(x^2/50)) - A * exp (-c/25*x)) := by
        have h1 := cross_le (r := (x-c)^2) A0 hD
        have h2 : phi 0 / 5 * exp (-(x^2/50))
                = exp (-c/25*x) * (phi 0 / 5 * exp (c^2/50) * exp (-((x-c)^2/50))) := by
            rw [show -(x^2/50) = -c/25*x + (c^2/50 + -((x-c)^2/50)) by ring, exp_add, exp_add]
            ring
        have h3 := mul_nonpos_of_nonneg_of_nonpos (exp_pos (-c/25*x)).le h1
        rw [h2]
        linarith
    have int1 := intervalIntegral.integral_mono_on (μ := volume) hab.le
        (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _) (fun x _ => pt x)
    rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
            (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_const_mul A, AG, sub_self, mul_zero, add_zero] at int1
    have var := exp_var hab mean
    calc _ ≤ _ := int1
        _ ≤ A * ((b-a)^2/12 * ∫ x in a..b, exp (-c/25*x)) := mul_le_mul_of_nonneg_left var A0.le
        _ = _ := by rw [← AG]; ring

end Witsenhausen.Anchor.Discharge
