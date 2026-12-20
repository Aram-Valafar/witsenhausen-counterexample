import AnchorCore
import AnchorStageE

/-! The three-term upper Mills bound at the left endpoint, divided by
the density at the right endpoint. The one-term bound is too large. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def millsThree (x : ℝ) := 25/x-625/x^3+46875/x^5

theorem mills_three {t : ℝ} (p : 0 < t) : survival t ≤ sourcePDF t*millsThree t := by
    let r (x : ℝ) := sourcePDF x*(1+234375/x^6)
    have der (x : ℝ) (h : x ∈ Ici t) :
            HasDerivAt (fun z => -(sourcePDF z*millsThree z)) (r x) x := by
        have v := (p.trans_le h).ne'
        have a := (hasDerivAt_const x (25:ℝ)).div (hasDerivAt_id' x) v
        have b := (hasDerivAt_const x (625:ℝ)).div ((hasDerivAt_id' x).pow 3) (pow_ne_zero _ v)
        have c := (hasDerivAt_const x (46875:ℝ)).div ((hasDerivAt_id' x).pow 5) (pow_ne_zero _ v)
        apply ((sourcePDF_deriv x).mul ((a.sub b).add c)).neg.congr_deriv
        simp only [r,Pi.pow_apply,Pi.div_apply,Pi.sub_apply,Pi.add_apply]
        field_simp
        ring
    have pos (x : ℝ) (h : x ∈ Ioi t) : 0 ≤ r x := by
        have := p.trans (mem_Ioi.mp h)
        have := sourcePDF_pos x
        unfold r
        positivity
    have j : Tendsto millsThree atTop (𝓝 0) := by
        have a (v : ℝ) (n : ℕ) (u : n ≠ 0) :
                Tendsto (fun x : ℝ => v/x^n) atTop (𝓝 0) :=
            tendsto_const_nhds.div_atTop (tendsto_pow_atTop u)
        simpa only [millsThree,pow_one,sub_zero,add_zero] using
            ((a 25 1 (by decide)).sub (a 625 3 (by decide))).add (a 46875 5 (by decide))
    have z : Tendsto (fun x => -(sourcePDF x*millsThree x)) atTop (𝓝 0) := by
        simpa using (sourcePDF_limit.mul j).neg
    have e := integral_Ioi_of_hasDerivAt_of_nonneg' der pos z
    rw [zero_sub,neg_neg] at e
    have w : IntegrableOn r (Ioi t) := by
        by_contra q
        rw [integral_undef q] at e
        have u : 0 < millsThree t := by
            unfold millsThree
            field_simp
            nlinarith only [sq_nonneg (t^2-12.5)]
        exact (mul_pos (sourcePDF_pos t) u).ne e
    have v := source_integral (S := Ioi t) measurableSet_Ioi (fun _ => 1)
    rw [setIntegral_const,smul_eq_mul,mul_one] at v
    simp only [mul_one] at v
    rw [survival,v,← e]
    apply integral_mono_ae (by
        by_contra h
        rw [integral_undef h] at v
        exact (source_Ioi t).ne' v) w
    filter_upwards with x
    apply le_mul_of_one_le_right (sourcePDF_pos x).le
    exact le_add_of_nonneg_right (by positivity)

theorem mass_density : survival 40.312 ≤ 0.742 * sourcePDF 40.432 := by
    have exp : Real.exp 0.1937856 ≤ 1.2141 := by
        have h := pow_le_pow_left₀ (Real.exp_pos (0.1937856/128)).le
            (Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)) 128
        rw [← Real.exp_nat_mul,show ((128:ℕ):ℝ)*(0.1937856/128) = 0.1937856 by norm_num] at h
        exact h.trans (by norm_num)
    have eq : sourcePDF 40.312 = sourcePDF 40.432*Real.exp 0.1937856 := by
        rw [sourcePDF_exp,sourcePDF_exp 40.432,mul_assoc,← Real.exp_add]
        norm_num
    apply (mills_three (t := 40.312) (by norm_num)).trans
    rw [eq,mul_assoc,mul_comm (0.742:ℝ)]
    apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
    norm_num [millsThree]
    linarith

theorem tail_mass_test : TailMassTest := by
    intro x hx y hy
    obtain ⟨z,c,e⟩ := Cal.density_secant x y
    have hz := uIcc_subset_Icc hx hy c
    have m := mass_density.trans (mul_le_mul_of_nonneg_left
        (sourcePDF_mono (by linarith only [hz.1]) hz.2) (by norm_num))
    rw [Cal.dq,Cal.F_tail,Cal.F_tail] at e
    rw [show survival x-survival y = sourcePDF z*(y-x) by linarith only [e],
        abs_mul,abs_of_pos (sourcePDF_pos z),abs_sub_comm y x,← mul_assoc,mul_comm |x-y|]
    exact mul_le_mul_of_nonneg_right m (abs_nonneg _)

end

end Witsenhausen.Anchor
