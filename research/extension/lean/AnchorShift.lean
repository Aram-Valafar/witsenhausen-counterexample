import AnchorMixtureScore

/-! Translation of a population and its likelihoods. Recentring commutes
with the Bayes problem, even for measures with a single atom. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable (A B : Cloud) (a : ℝ)

def rebase : Cloud where
    μ := A.μ.map (fun t => t-a)
    finite := inferInstance
    live := by
        rw [Measure.real_def,Measure.map_apply (by fun_prop) MeasurableSet.univ,
            preimage_univ]
        exact A.live

theorem mass_rebase : (A.rebase a).mass = A.mass := by
    unfold mass rebase
    dsimp only
    rw [Measure.real_def,Measure.map_apply (by fun_prop) MeasurableSet.univ,preimage_univ]
    rfl

theorem merge_rebase : (A.merge B).rebase a = (A.rebase a).merge (B.rebase a) :=
    ext_measure (Measure.map_add _ _ (by fun_prop))

theorem rebase_integral {f : ℝ → ℝ} (h : Measurable f) :
        (∫ u, f u ∂(A.rebase a).μ) = ∫ t, f (t-a) ∂A.μ :=
    integral_map (by fun_prop) h.aestronglyMeasurable

theorem den_rebase (y : ℝ) : (A.rebase a).den y = A.den (a+y) := by
    unfold den
    rw [rebase_integral _ _ (by fun_prop)]
    simp_rw [show ∀ t, y-(t-a) = a+y-t by intro t; ring]

theorem predict_rebase : (A.rebase a).predict = err A.predict a := by
    funext y
    unfold err predict
    rw [den_rebase]
    unfold num
    rw [rebase_integral _ _ (by fun_prop)]
    simp_rw [show ∀ t, y-(t-a) = a+y-t by intro t; ring,sub_mul]
    rw [integral_sub (A.num_int _) ((A.den_int _).const_mul a),integral_const_mul,
        sub_div,← den, mul_div_cancel_right₀ _ (A.den_pos _).ne']

theorem weight_eq (y : ℝ) : A.weight y = ∫ a, tilt a y ∂A.μ := by
    rw [weight,den,← integral_div]
    apply integral_congr_ae
    filter_upwards with t
    rw [phi_tilt,mul_div_cancel_left₀ _ (phi_pos _).ne']

theorem weight_num (y : ℝ) : A.weight y*A.predict y = ∫ a, a*tilt a y ∂A.μ := by
    rw [weight,div_mul_eq_mul_div,den_mul,num,← integral_div]
    apply integral_congr_ae
    filter_upwards with t
    rw [phi_tilt,mul_left_comm,mul_div_cancel_left₀ _ (phi_pos _).ne']

theorem weight_deriv (y : ℝ) : HasDerivAt A.weight (A.weight y*A.predict y) y := by
    apply ((A.den_deriv y).div (phi_deriv y) (phi_pos _).ne').congr_deriv
    rw [weight]
    have := (phi_pos y).ne'
    field_simp
    ring

@[fun_prop] theorem weight_continuous : Continuous A.weight :=
    continuous_iff_continuousAt.mpr fun y => (A.weight_deriv y).continuousAt

variable {A} {l r : ℝ}

theorem Within.rebase (h : A.Within l r) (x : ℝ) :
        (A.rebase x).Within (l-x) (r-x) := by
    refine ⟨sub_le_sub_right h.lt _,?_⟩
    apply (ae_map_iff (by fun_prop) measurableSet_Icc).mpr
    filter_upwards [h.bound] with t ht
    exact ⟨sub_le_sub_right ht.1 _,sub_le_sub_right ht.2 _⟩

theorem Within.center_rebase (h : A.Within l r) (x : ℝ) :
        (A.rebase x).center = A.center - x := by
    rw [Cloud.center,mass_rebase,rebase_integral _ _ (by fun_prop),
        integral_sub h.int (integrable_const _),integral_const_mass,sub_div,
        mul_div_cancel_left₀ _ A.mass_pos.ne']
    rfl

theorem Within.variance_rebase (h : A.Within l r) (x : ℝ) :
        (A.rebase x).variance = A.variance := by
    rw [variance,h.center_rebase,mass_rebase,rebase_integral _ _ (by fun_prop)]
    simp_rw [sub_sub_sub_cancel_right]
    rfl

theorem Within.D_rebase (h : A.Within l r) (x : ℝ) :
        (A.rebase x).D = A.D := by
    rw [D,area,predict_rebase,risk_err,rebase_integral _ _]
    · simp [D,area]
    · exact (risk_differentiable h.bounded_predict).continuous.measurable.comp
          (by fun_prop : Measurable (fun u => x+u))

theorem Within.moderate_weight (h : A.Within l r) : Moderate A.weight := by
    refine ⟨A.weight_continuous.measurable,A.mass,|l|+|r|,A.mass_pos.le,fun y => ?_⟩
    rw [abs_of_pos (A.weight_pos _),weight_eq,← integral_const_mass]
    apply integral_mono_ae (h.integrable (by unfold tilt; fun_prop)) (integrable_const _)
    filter_upwards [h.bound] with t ht
    exact tilt_le (abs_le.mpr ⟨by linarith [neg_le_abs l,abs_nonneg r,ht.1],
        by linarith [le_abs_self r,abs_nonneg l,ht.2]⟩) y

end Cloud

end

end Witsenhausen.Anchor
