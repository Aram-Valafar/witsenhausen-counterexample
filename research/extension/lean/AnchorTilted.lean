import AnchorSpacing
import AnchorSixth

/-! Mean of a tilted band. Compare the tilted density with a single
exponential at the sign change of the centered displacement, without
differentiating the encoder at either cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T R a b x y u r : ℝ}

def tilted (s : ℝ → ℝ) (y x : ℝ) := sourcePDF x*phi (y-s x)

theorem exponential_test (l : T < R) (h : 0 < r) (A : ℝ) (p : 0 ≤ A) :
        (∫ x in Ioo T R, (x-T-1/r)*Real.exp (-r*x)*A) ≤ 0 := by
    let f (x : ℝ) := -(x-T)/r*Real.exp (-r*x)*A
    have d (x : ℝ) : HasDerivAt f ((x-T-1/r)*Real.exp (-r*x)*A) x := by
        have v := hasDerivAt_id' x
        apply ((((v.sub_const T).neg.div_const r).mul
            (v.const_mul (-r)).exp).mul_const A).congr_deriv
        simp only [Pi.neg_apply]
        field_simp
        ring
    have m : Continuous (fun x => (x-T-1/r)*Real.exp (-r*x)*A) := by fun_prop
    rw [← integral_Ioc_eq_integral_Ioo,← intervalIntegral.integral_of_le l.le,
        intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x)
            (m.intervalIntegrable _ _)]
    simp only [f,sub_self,neg_zero,zero_div,zero_mul,sub_zero]
    exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
        (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (sub_nonneg.mpr l.le)) h.le)
            (Real.exp_pos _).le) p

theorem exponential_mean (l : T < R) (h : 0 < r) {w : ℝ → ℝ}
        (p : ∀ x, 0 ≤ w x) (i : IntegrableOn (fun x => (x-T-1/r)*w x) (Ioo T R))
        (e : AntitoneOn (fun x => Real.exp (r*x)*w x) (Ioo T R)) :
        (∫ x in Ioo T R, (x-T-1/r)*w x) ≤ 0 := by
    let c := T+1/r
    by_cases k : c < R
    · have t : c ∈ Ioo T R := ⟨lt_add_of_pos_right _ (by positivity),k⟩
      let A := Real.exp (r*c)*w c
      have a := exponential_test l h A (mul_nonneg (Real.exp_pos _).le (p _))
      have m : Continuous (fun x => (x-T-1/r)*Real.exp (-r*x)*A) := by fun_prop
      refine le_trans (setIntegral_mono_on i (m.integrableOn_Icc.mono_set Ioo_subset_Icc_self)
          measurableSet_Ioo ?_) a
      intro x hx
      have j : (x-T-1/r)*w x =
              (x-T-1/r)*Real.exp (-r*x)*(Real.exp (r*x)*w x) := by
          rw [mul_assoc _ _ (_*_),← mul_assoc (Real.exp _),← Real.exp_add,
              neg_mul,neg_add_cancel,Real.exp_zero,one_mul]
      rw [j]
      rcases le_total x c with d|d
      · exact mul_le_mul_of_nonpos_left (e hx t d) (mul_nonpos_of_nonpos_of_nonneg
            (by unfold c at d;linarith) (Real.exp_pos _).le)
      exact mul_le_mul_of_nonneg_left (e t hx d) (mul_nonneg
          (by unfold c at d; linarith) (Real.exp_pos _).le)
    apply setIntegral_nonpos measurableSet_Ioo
    intro x hx
    exact mul_nonpos_of_nonpos_of_nonneg (by unfold c at k;linarith only [k,hx.2]) (p x)

namespace Walk

variable (j : Walk s g T a b R)
include j

theorem decay {Y : ℝ} (n : 0 ≤ Y) (w : y-b ≤ Y) (h : r ≤ T/25-Y/13) :
        AntitoneOn (fun x => Real.exp (r*x)*tilted s y x) (Ioo T R) := by
    intro x hx u hu e
    have l := j.ruling.lip hx hu e
    have f (v : ℝ) : Real.exp (r*v)*tilted s y v =
            sourcePDF 0*phi 0*Real.exp (r*v-v^2/50-(y-s v)^2/2) := by
        rw [tilted,sourcePDF_exp v,phi_exp (y-s v)]
        simp only [sub_eq_add_neg,Real.exp_add]
        ring
    dsimp only
    rw [f,f]
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg (sourcePDF_pos _).le (phi_pos _).le)
    apply Real.exp_le_exp.mpr
    have p := j.facing.response.monotone e
    have v := mul_le_mul_of_nonneg_right (show 2*y-s x-s u ≤ 2*Y by
        linarith only [j.next hx.1,j.next hu.1,w]) (sub_nonneg.mpr p)
    have k := mul_le_mul_of_nonneg_left l n
    linarith only [v,k,mul_le_mul_of_nonneg_right h (sub_nonneg.mpr e),
        mul_nonneg (sub_nonneg.mpr e) (show 0 ≤ x+u-2*T by linarith only [hx.1,hu.1])]

theorem tilt_mean {Y : ℝ} (n : 0 ≤ Y) (w : y-b ≤ Y) (h : r ≤ T/25-Y/13)
        (p : 0 < r) :
        (∫ x in Ioo T R, influence s y (b+1/(13*r)) x ∂source) ≤ 0 := by
    have m := j.facing.measurable
    let f (x : ℝ) := (x-T-1/r)*phi (y-s x)
    have i : Integrable f source := by
        have c : Moderate (fun x => |x-T-1/r| * phi 0) := by fun_prop
        apply (c.integrable 0 25).mono' (by unfold f; fun_prop)
        filter_upwards with x
        unfold f
        rw [Real.norm_eq_abs,abs_mul,abs_of_pos (phi_pos _)]
        exact mul_le_mul_of_nonneg_left (phi_le _) (abs_nonneg _)
    have l := pdf_integrable (v := 25) (m := 0) (by norm_num) i
    have u : Integrable (fun x => (x-T-1/r)*tilted s y x) volume := by
        apply l.congr
        filter_upwards with x
        change sourcePDF x*f x = _
        unfold f tilted
        ring
    have e := exponential_mean j.ordered p (fun t => mul_nonneg (sourcePDF_pos t).le
        (phi_pos (y-s t)).le) u.integrableOn (j.decay n w h)
    have q : (∫ x in Ioo T R, f x ∂source) ≤ 0 := by
        rw [source_integral measurableSet_Ioo]
        refine le_trans (le_of_eq (setIntegral_congr_fun measurableSet_Ioo ?_)) e
        intro x _
        unfold f
        ring
    have k := setIntegral_mono_on (s := Ioo T R) (influence_int m y (b+1/(13*r))).integrableOn
        (i.integrableOn.div_const 13) measurableSet_Ioo (by
            intro x hx
            change (s x-(b+1/(13*r)))*phi (y-s x) ≤ f x/13
            unfold f
            rw [mul_div_right_comm,show 1/(13*r) = 1/r/13 by ring]
            apply mul_le_mul_of_nonneg_right _ (phi_pos _).le
            linarith only [(j.action hx).2])
    rw [integral_div] at k
    exact k.trans (div_nonpos_of_nonpos_of_nonneg q (by norm_num))

end Walk
end Excess

end

end Witsenhausen.Anchor
