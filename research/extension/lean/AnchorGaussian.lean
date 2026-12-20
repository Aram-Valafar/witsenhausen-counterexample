import AnchorReceiver

/-! Differentiating Gaussian expectations with the observation held fixed.
Exponential envelopes are stable under multiplication and all polynomial
moments needed in the action risk. -/

open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

noncomputable section

variable {f g : ℝ → ℝ}

structure Moderate (f : ℝ → ℝ) : Prop where
    measurable : Measurable f
    bound : ∃ c d : ℝ, 0 ≤ c ∧ ∀ x, |f x| ≤ c * Real.exp (d * |x|)

theorem exp_abs_integrable (t : ℝ) (m : ℝ) (v : ℝ≥0) :
        Integrable (fun x => Real.exp (t*|x|)) (gaussianReal m v) := by
    refine ((integrable_exp_mul_gaussianReal t).add (integrable_exp_mul_gaussianReal (-t))).mono'
        (by fun_prop) (Eventually.of_forall fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), Pi.add_apply]
    rcases le_total 0 x with h|h
    · rw [abs_of_nonneg h]
      exact le_add_of_nonneg_right (Real.exp_pos _).le
    · rw [abs_of_nonpos h, mul_neg, ← neg_mul]
      exact le_add_of_nonneg_left (Real.exp_pos _).le

theorem Moderate.integrable (h : Moderate f) (m : ℝ) (v : ℝ≥0) :
        Integrable f (gaussianReal m v) := by
    obtain ⟨c,d,_,k⟩ := h.bound
    exact ((exp_abs_integrable d m v).const_mul c).mono' h.measurable.aestronglyMeasurable
        (Eventually.of_forall fun x => by rw [Real.norm_eq_abs]; exact k x)

theorem LinearGrowth.moderate (h : LinearGrowth f) (hf : Measurable f) : Moderate f := by
    obtain ⟨c,h⟩ := h
    have hc : 0 ≤ c := (abs_nonneg _).trans (by simpa using h 0 : |f 0| ≤ c)
    refine ⟨hf,c,1,hc,fun x => (h x).trans ?_⟩
    rw [one_mul, add_comm]
    exact mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) hc

theorem moderate_id : Moderate (fun x : ℝ => x) := by
    apply LinearGrowth.moderate _ measurable_id
    exact ⟨1, fun x => by rw [id_eq]; linarith⟩

theorem moderate_const (c : ℝ) : Moderate (fun _ => c) :=
    ⟨measurable_const, |c|, 0, abs_nonneg _, fun _ => by simp⟩

theorem Moderate.mul (h : Moderate f) (k : Moderate g) : Moderate (fun x => f x * g x) := by
    obtain ⟨c,d,hc,hf⟩ := h.bound
    obtain ⟨e,t,he,hg⟩ := k.bound
    refine ⟨h.measurable.mul k.measurable, c*e, d+t, mul_nonneg hc he, fun x => ?_⟩
    rw [abs_mul, add_mul d, Real.exp_add, mul_mul_mul_comm]
    exact mul_le_mul (hf x) (hg x) (abs_nonneg _) (by positivity)

theorem Moderate.sq (h : Moderate f) : Moderate (fun x => f x ^ 2) := by
    simpa only [pow_two] using h.mul h

theorem Moderate.sub (h : Moderate f) (k : Moderate g) : Moderate (fun x => f x - g x) := by
    obtain ⟨c,d,hc,hf⟩ := h.bound
    obtain ⟨e,t,he,hg⟩ := k.bound
    refine ⟨h.measurable.sub k.measurable, c+e, max d t, add_nonneg hc he, fun x => ?_⟩
    rw [add_mul]
    have b (a : ℝ) (ha : a ≤ max d t) : Real.exp (a * |x|) ≤ Real.exp (max d t * |x|) :=
        Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right ha (abs_nonneg _))
    exact (abs_sub _ _).trans (add_le_add
        ((hf x).trans (mul_le_mul_of_nonneg_left (b d (le_max_left _ _)) hc))
        ((hg x).trans (mul_le_mul_of_nonneg_left (b t (le_max_right _ _)) he)))

def tilt (a y : ℝ) := Real.exp (a*y - a^2/2)

theorem tilt_le {a b : ℝ} (h : |a| ≤ b) (y : ℝ) : tilt a y ≤ Real.exp (b * |y|) := by
    apply Real.exp_le_exp.mpr
    refine (sub_le_self _ (by positivity)).trans ((le_abs_self _).trans ?_)
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_right h (abs_nonneg _)

@[fun_prop] theorem tilt_measurable (a : ℝ) : Measurable (tilt a) := by
    unfold tilt
    fun_prop

theorem moderate_tilt (a : ℝ) : Moderate (tilt a) := by
    refine ⟨tilt_measurable a, 1, |a|, zero_le_one, fun y => ?_⟩
    rw [abs_of_pos (show 0 < tilt a y from Real.exp_pos _), one_mul]
    exact tilt_le le_rfl y

theorem moderate_abs_exp (t : ℝ) : Moderate (fun y => Real.exp (t*|y|)) := by
    refine ⟨by fun_prop, 1, t, zero_le_one, fun y => ?_⟩
    rw [abs_of_pos (Real.exp_pos _), one_mul]

theorem tilt_derivative (a y : ℝ) :
        HasDerivAt (fun x => tilt x y) ((y-a)*tilt a y) a := by
    have d := (((hasDerivAt_id' a).mul_const y).sub
        (((hasDerivAt_id' a).pow 2).div_const 2)).exp
    apply d.congr_deriv
    norm_num [tilt]
    ring

def smooth (f : ℝ → ℝ) (a : ℝ) := ∫ y, f y * tilt a y ∂noise

theorem smooth_eq (hf : Measurable f) (a : ℝ) :
        smooth f a = ∫ z, f (a+z) ∂noise := by
    have hm : noise.map (fun z => a+z) = gaussianReal a 1 := by
        rw [noise, gaussianReal_map_const_add, zero_add]
    have s : Measurable (fun z : ℝ => a+z) := by fun_prop
    rw [← integral_map s.aemeasurable hf.aestronglyMeasurable, hm, smooth,
        integral_gaussianReal_eq_integral_smul one_ne_zero,
        integral_gaussianReal_eq_integral_smul one_ne_zero]
    apply integral_congr_ae
    filter_upwards with y
    simp only [smul_eq_mul, gaussianPDFReal, NNReal.coe_one, sub_zero, mul_one, tilt]
    rw [show -(y-a)^2/2 = -y^2/2 + (a*y - a^2/2) by ring, Real.exp_add]
    ring

theorem Moderate.shift (h : Moderate f) (a : ℝ) : Integrable (fun z => f (a+z)) noise := by
    have e := h.integrable a 1
    have hm : noise.map (fun z => a+z) = gaussianReal a 1 := by
        rw [noise, gaussianReal_map_const_add, zero_add]
    rw [← hm] at e
    exact e.comp_measurable (by fun_prop : Measurable (fun z : ℝ => a+z))

theorem smooth_deriv (h : Moderate f) (a : ℝ) :
        HasDerivAt (smooth f) (smooth (fun y => y * f y) a - a * smooth f a) a := by
    let F (x y : ℝ) := f y * tilt x y
    let G (x y : ℝ) := y*f y*tilt x y - x*(f y*tilt x y)
    let r := |a| + 1
    let bound (y : ℝ) := |y*f y*Real.exp (r*|y|)| + r*|f y*Real.exp (r*|y|)|
    have rp : 0 ≤ r := by unfold r; positivity
    have i (x : ℝ) : Integrable (F x) noise := (h.mul (moderate_tilt x)).integrable _ _
    have j (x : ℝ) : Integrable (fun y => y*f y*tilt x y) noise :=
        ((moderate_id.mul h).mul (moderate_tilt x)).integrable _ _
    have ib : Integrable bound noise :=
        (((moderate_id.mul h).mul (moderate_abs_exp r)).integrable _ _).abs.add
            (((h.mul (moderate_abs_exp r)).integrable _ _).abs.const_mul r)
    have hu (y x : ℝ) (hx : x ∈ Metric.ball a 1) : ‖G x y‖ ≤ bound y := by
        have le : |x| ≤ r := by
            rw [Metric.mem_ball, Real.dist_eq] at hx
            have t := abs_add_le (x-a) a
            rw [sub_add_cancel] at t
            unfold r
            linarith
        have k (b : ℝ) : |b*tilt x y| ≤ |b*Real.exp (r*|y|)| := by
            rw [abs_mul, abs_mul, abs_of_pos (show 0 < tilt x y from Real.exp_pos _),
                abs_of_pos (Real.exp_pos _)]
            exact mul_le_mul_of_nonneg_left (tilt_le le y) (abs_nonneg _)
        unfold G
        rw [Real.norm_eq_abs]
        refine (abs_sub _ _).trans (add_le_add (k _) ?_)
        rw [abs_mul]
        exact mul_le_mul le (k _) (abs_nonneg _) rp
    have dg (y x : ℝ) : HasDerivAt (fun t => F t y) (G x y) x :=
        ((tilt_derivative x y).const_mul (f y)).congr_deriv (by unfold G; ring)
    have v := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := noise) (x₀ := a)
        (F := F) (F' := G) (ε := 1) one_pos
        (Eventually.of_forall fun x => (i x).aestronglyMeasurable) (i a)
        ((j a).sub ((i a).const_mul a)).aestronglyMeasurable
        (Eventually.of_forall hu) ib (Eventually.of_forall fun y x _ => dg y x)).2
    apply v.congr_deriv
    unfold G
    rw [integral_sub (j a) ((i a).const_mul a), integral_const_mul]
    rfl

theorem smooth_continuous (h : Moderate f) : Continuous (smooth f) :=
    continuous_iff_continuousAt.mpr fun a => (smooth_deriv h a).continuousAt

theorem risk_integrable (h : Moderate g) (a : ℝ) :
        Integrable (fun z => (g (a+z) - a)^2) noise :=
    (h.sub (moderate_const a)).sq.shift a

theorem risk_nonneg (g : ℝ → ℝ) (a : ℝ) : 0 ≤ risk g a :=
    integral_nonneg fun _ => sq_nonneg _

theorem risk_formula (h : Moderate g) :
        risk g = fun a => smooth (fun y => g y^2) a - 2*a*smooth g a + a^2 := by
    funext a
    rw [risk, smooth_eq h.sq.measurable, smooth_eq h.measurable]
    have u (z : ℝ) : (g (a+z)-a)^2 = g (a+z)^2 - 2*a*g (a+z) + a^2 := by ring
    simp_rw [u]
    have k : Integrable (fun z => g (a+z)^2 - 2*a*g (a+z)) noise :=
        (h.sq.shift a).sub ((h.shift a).const_mul (2*a))
    rw [integral_add k (integrable_const _),
        integral_sub (h.sq.shift a) ((h.shift a).const_mul (2*a)),
        integral_const_mul, integral_const, measureReal_univ_eq_one, one_smul]

theorem risk_differentiable (h : Moderate g) : Differentiable ℝ (risk g) := by
    have c : Differentiable ℝ (smooth g) := fun a => (smooth_deriv h a).differentiableAt
    have d : Differentiable ℝ (smooth (fun x => g x ^ 2)) :=
        fun a => (smooth_deriv h.sq a).differentiableAt
    rw [risk_formula h]
    fun_prop

theorem conditional_continuous (h : Moderate g) :
        Continuous (fun z : ℝ × ℝ => conditional g z.1 z.2) := by
    have := (risk_differentiable h).continuous
    unfold conditional
    fun_prop

theorem loss_eq (h : Moderate g) (s : ℝ → ℝ) (x : ℝ) :
        lossAt s g x = ENNReal.ofReal (conditional g x (s x)) := by
    have i := risk_integrable h (s x)
    rw [lossAt, conditional, ENNReal.ofReal_add (by positivity) (risk_nonneg g (s x)), risk,
        ofReal_integral_eq_lintegral_ofReal i (Eventually.of_forall fun _ => sq_nonneg _)]
    simp_rw [ENNReal.ofReal_add (by positivity : 0 ≤ (s x-x)^2/25) (sq_nonneg _)]
    rw [lintegral_add_left measurable_const]
    simp

end

end Witsenhausen.Anchor
