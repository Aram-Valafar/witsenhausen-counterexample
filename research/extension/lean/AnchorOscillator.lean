import AnchorDerivatives

/-! The Gaussian oscillator and endpoint comparisons. This invokes the
Wronskian lemmas with explicit sine and cosine tests. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Real

variable {g : ℝ → ℝ} {a b k : ℝ}

theorem symmetric_integral {f : ℝ → ℝ} (h : Measurable f) (v : ℝ≥0) :
        (∫ x, f (-x) ∂gaussianReal 0 v) = ∫ x, f x ∂gaussianReal 0 v := by
    rw [← integral_map (by fun_prop : Measurable (fun x : ℝ => -x)).aemeasurable
        h.aestronglyMeasurable, gaussianReal_map_neg, neg_zero]

theorem risk_reflect (hg : Measurable g) : risk (reflect g) = fun x => risk g (-x) := by
    funext x
    let f (z : ℝ) := (g (-x+z) - -x)^2
    change _ = ∫ z, f z ∂noise
    rw [← symmetric_integral (by unfold f; fun_prop : Measurable f)]
    apply integral_congr_ae
    filter_upwards with z
    unfold f reflect
    rw [neg_add]
    ring

theorem velocity_reflect (h : Moderate g) :
        velocity (reflect g) = fun x => -velocity g (-x) := by
    funext x
    apply (risk_deriv h.reflect x).unique
    rw [risk_reflect h.measurable]
    exact ((risk_deriv h (-x)).comp x (hasDerivAt_id' x).neg).congr_deriv (by simp)

theorem curvature_reflect (h : Moderate g) :
        curvature (reflect g) = fun x => curvature g (-x) := by
    funext x
    apply (velocity_deriv h.reflect x).unique
    rw [velocity_reflect h]
    exact ((velocity_deriv h (-x)).comp x (hasDerivAt_id' x).neg).neg.congr_deriv (by simp)

def forcing (k z : ℝ) := 4*(k^2-1)/(z^2 + (k^2-1)) - 2

def crest (k : ℝ) := (∫ z, forcing k z ∂noise) / k^2

theorem forcing_integrable (hk : 1 < k) : Integrable (forcing k) noise := by
    apply (integrable_const (2:ℝ)).mono' (by
        apply Measurable.aestronglyMeasurable
        unfold forcing
        fun_prop)
    filter_upwards with z
    have q : 0 < k^2-1 := by nlinarith
    have h : 0 < z^2 + (k^2-1) := by positivity
    rw [norm_eq_abs, abs_le, forcing]
    have e : 4*(k^2-1)/(z^2 + (k^2-1)) ≤ 4 :=
        (div_le_iff₀ h).mpr (by nlinarith [sq_nonneg z])
    have l : 0 ≤ 4*(k^2-1)/(z^2 + (k^2-1)) := by positivity
    constructor <;> linarith

theorem forcing_floor (hk : 1 < k) (z e : ℝ) :
        forcing k z ≤ z*(z*e^2) - e^2 - 4*(z*e) + 2 + k^2*e^2 := by
    have h : 0 < z^2 + (k^2-1) := by nlinarith [sq_nonneg z]
    rw [forcing, sub_le_iff_le_add, div_le_iff₀ h]
    nlinarith only [sq_nonneg ((z^2+(k^2-1))*e-2*z)]

theorem oscillator (h : Moderate g) (hk : 1 < k) (x : ℝ) :
        0 ≤ curvature g x + k^2 * (risk g x - crest k) := by
    have t := h.err x
    have a := ((((moderate_id.mul (moderate_id.mul t.sq)).sub t.sq).sub
        ((moderate_const 4).mul (moderate_id.mul t))).add (moderate_const 2)).integrable 0 1
    have b := (t.sq.integrable 0 1).const_mul (k^2)
    have i := integral_mono (forcing_integrable hk) (a.add b)
        (fun z => forcing_floor hk z (err g x z))
    rw [Pi.add_def, integral_add a b, integral_const_mul] at i
    have e : (∫ z, forcing k z ∂noise) = k^2 * crest k := by
        rw [crest, mul_div_cancel₀ _ (by nlinarith : k^2 ≠ 0)]
    rw [e] at i
    rw [curvature_integral h]
    change 0 ≤ _ + k^2*((∫ z, err g x z ^ 2 ∂noise) - crest k)
    linarith

theorem cos_order {F V A : ℝ → ℝ} {C : ℝ} (hab : a < b) (hk : 0 < k)
        (span : k*(b-a) ≤ π)
        (f : ∀ t, HasDerivAt F (V t) t) (v : ∀ t, HasDerivAt V (A t) t)
        (force : ∀ t, 0 ≤ A t + k^2*(F t-C)) (l : F a < C) (r : F b < C) :
        V a < V b := by
    let u (x : ℝ) := k*(x-(a+b)/2)
    let w (x : ℝ) := Real.cos (u x)
    let s (x : ℝ) := -Real.sin (u x)*k
    have du (x : ℝ) : HasDerivAt u k x := by
        simpa only [mul_one] using (((hasDerivAt_id' x).sub_const ((a+b)/2)).const_mul k)
    have e : u b = -u a := by unfold u; ring
    apply Contact.low_risk_slope_order F V A w s a b (k^2) C hab f v
        (fun x => (du x).cos) _ _ (fun t _ => force t) _ _ _ l r
    · intro t
      exact ((du t).sin.neg.mul_const k).congr_deriv (by unfold w; ring)
    · intro t ht
      apply Real.cos_nonneg_of_mem_Icc
      unfold u
      constructor <;> nlinarith [mul_le_mul_of_nonneg_left ht.1 hk.le,
          mul_le_mul_of_nonneg_left ht.2 hk.le]
    · simp only [w, e, Real.cos_neg]
    · simp only [s, e, Real.sin_neg]; ring
    · unfold s
      rw [← Real.sin_neg]
      apply mul_pos _ hk
      apply Real.sin_pos_of_pos_of_lt_pi
      · unfold u; nlinarith
      · unfold u; nlinarith [Real.pi_pos]

theorem right_oscillator (h : Moderate g) (hk : 1 < k) (hab : a ≤ b)
        (span : k*(b-a) ≤ π) :
        crest k + (risk g a - crest k)*Real.cos (k*(b-a)) +
        velocity g a * Real.sin (k*(b-a)) / k ≤ risk g b := by
    let u (x : ℝ) := k*(b-x)
    let w (x : ℝ) := Real.sin (u x)
    let v (x : ℝ) := -k * Real.cos (u x)
    have du (x : ℝ) : HasDerivAt u (-k) x :=
        (((hasDerivAt_id' x).const_sub b).const_mul k).congr_deriv (by ring)
    have dw (x : ℝ) : HasDerivAt w (v x) x :=
        (du x).sin.congr_deriv (by unfold v; ring)
    have dv (x : ℝ) : HasDerivAt v (-(k^2)*w x) x :=
        ((du x).cos.const_mul (-k)).congr_deriv (by unfold w; ring)
    have pos (t : ℝ) (ht : t ∈ Icc a b) : 0 ≤ w t := by
        apply Real.sin_nonneg_of_nonneg_of_le_pi
        · exact mul_nonneg (by linarith) (sub_nonneg.mpr ht.2)
        · unfold u; nlinarith [ht.1]
    have y := Contact.oscillator_comparison _ _ _ _ _ _ _ _ _ hab (risk_deriv h)
        (velocity_deriv h) dw dv pos (fun t _ => oscillator h hk t)
    simp only [w, u, v, sub_self, mul_zero, Real.cos_zero, Real.sin_zero] at y
    rw [← le_sub_iff_add_le', div_le_iff₀ (by linarith : 0 < k)]
    linarith

theorem left_oscillator (h : Moderate g) (hk : 1 < k) (hab : a ≤ b)
        (span : k*(b-a) ≤ π) :
        crest k + (risk g b - crest k)*Real.cos (k*(b-a)) -
        velocity g b * Real.sin (k*(b-a)) / k ≤ risk g a := by
    have e : -a - -b = b - a := by ring
    have y := right_oscillator h.reflect hk (neg_le_neg hab) (e.symm ▸ span)
    simpa only [risk_reflect h.measurable, velocity_reflect h, e, neg_neg, neg_mul,
        neg_div, sub_eq_add_neg] using y

theorem stationary_oscillator (h : Moderate g) (hk : 1 < k) (ha : velocity g a = 0)
        (span : k*|b-a| ≤ π) :
        crest k + (risk g a - crest k)*Real.cos (k*|b-a|) ≤ risk g b := by
    rcases le_total a b with l|l
    · rw [abs_of_nonneg (sub_nonneg.mpr l)] at span ⊢
      simpa only [ha, zero_mul, zero_div, add_zero] using right_oscillator h hk l span
    · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr l)] at span ⊢
      simpa only [ha, zero_mul, zero_div, sub_zero] using left_oscillator h hk l span

theorem slope_oscillator (h : Moderate g) (hk : 1 < k) (hab : a ≤ b)
        (span : k*(b-a) ≤ π/2) (ha : velocity g a = 0) :
        (crest k - risk g a)*k*Real.sin (k*(b-a)) ≤ velocity g b := by
    let u (x : ℝ) := k*(b-x)
    let w (x : ℝ) := Real.cos (u x)
    let v (x : ℝ) := k * Real.sin (u x)
    have du (x : ℝ) : HasDerivAt u (-k) x :=
        (((hasDerivAt_id' x).const_sub b).const_mul k).congr_deriv (by ring)
    have dw (x : ℝ) : HasDerivAt w (v x) x :=
        (du x).cos.congr_deriv (by unfold v; ring)
    have dv (x : ℝ) : HasDerivAt v (-(k^2)*w x) x :=
        ((du x).sin.const_mul k).congr_deriv (by unfold w; ring)
    have pos (t : ℝ) (ht : t ∈ Icc a b) : 0 ≤ w t := by
        apply Real.cos_nonneg_of_mem_Icc
        unfold u
        constructor <;> nlinarith [ht.1, ht.2, Real.pi_pos]
    have y := Contact.stationary_oscillator_comparison _ _ _ _ _ _ _ _ _ hab (risk_deriv h)
        (velocity_deriv h) dw dv pos (fun t _ => oscillator h hk t) ha
    simp only [w, u, v, sub_self, mul_zero, Real.cos_zero, Real.sin_zero] at y
    linarith

theorem risk_velocity_order (h : Moderate g) (hk : 1 < k) (hab : a < b)
        (span : k*(b-a) ≤ π) (ha : risk g a < crest k) (hb : risk g b < crest k) :
        velocity g a < velocity g b :=
    cos_order hab (by linarith : 0 < k) span (risk_deriv h) (velocity_deriv h)
        (oscillator h hk) ha hb

theorem Best.stationary {x : ℝ} (ha : Best g x a) (h : Moderate g) :
        velocity g a = 0.08*(x-a) := (ha.euler h).deriv

theorem short_tie {x : ℝ} (h : Moderate g) (hk : 1 < k) (hab : a < b)
        (span : k*(b-a) ≤ π) (ha : Best g x a) (hb : Best g x b) :
        crest k + 0.08/k^2 ≤ conditional g x a := by
    let v (t : ℝ) := 0.08*(t-x) + velocity g t
    let A (t : ℝ) := 0.08 + curvature g t
    have d (t : ℝ) : HasDerivAt (conditional g x) (v t) t :=
        (((((hasDerivAt_id' t).sub_const x).pow 2).div_const 25).add
            (risk_deriv h t)).congr_deriv (by unfold v; norm_num; ring)
    have dd (t : ℝ) : HasDerivAt v (A t) t :=
        ((((hasDerivAt_id' t).sub_const x).const_mul 0.08).add
            (velocity_deriv h t)).congr_deriv (by unfold A; ring)
    have force (t : ℝ) :
            0 ≤ A t + k^2*(conditional g x t - (crest k + 0.08/k^2)) := by
        unfold A conditional
        have e : k^2*(0.08/k^2) = 0.08 := mul_div_cancel₀ _ (by nlinarith)
        linarith [oscillator h hk t, mul_nonneg (sq_nonneg k) (sq_nonneg (t-x))]
    by_contra! e
    have u := cos_order hab (by linarith : 0 < k) span d dd force e
        ((hb a).trans_lt e)
    unfold v at u
    linarith [ha.stationary h, hb.stationary h]

end

end Witsenhausen.Anchor
