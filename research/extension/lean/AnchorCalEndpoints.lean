import AnchorCalQuantile

/-! Moving-endpoint costs in signed probability coordinates. Every
primitive identity is oriented from the trial cut to the actual cut, including
inward moves. The physical and probability curvature bounds are separate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

def dq (x y : ℝ) := F y-F x

def toll (x y b r : ℝ) :=
    (J y-J x-2*b*(L y-L x)+b^2*dq x y)/25 + r*dq x y

def tailPrice (b r x : ℝ) := (1+b^2/25+r)*survival x+(x-2*b)*sourcePDF x

theorem toll_tail (x y b r : ℝ) :
        toll x y b r = tailPrice b r x - tailPrice b r y := by
    unfold toll tailPrice J L dq
    rw [F_tail,F_tail]
    ring

theorem toll_integral (x y b r : ℝ) :
        toll x y b r = ∫ z in x..y, ((z-b)^2/25+r)*sourcePDF z := by
    have d (z : ℝ) : HasDerivAt (fun t => toll x t b r)
            (((z-b)^2/25+r)*sourcePDF z) z := by
        have j := (F_deriv z).sub_const (F x)
        apply ((((((J_deriv z).sub_const (J x)).sub
            (((L_deriv z).sub_const (L x)).const_mul (2*b))).add
            (j.const_mul (b^2))).div_const 25).add (j.const_mul r)).congr_deriv
        ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun z _ => d z)
        ((by fun_prop : Continuous (fun z => ((z-b)^2/25+r)*sourcePDF z)).intervalIntegrable _ _)]
    simp [toll,dq]

theorem jump_toll (x y a b c d : ℝ) :
        toll x y a c - toll x y b d =
        dq x y * (((a-x)^2/25+c)-((b-x)^2/25+d)) + 2/25*(b-a)*bend x y := by
    unfold toll dq bend
    ring

theorem average_endpoint (x y : ℝ) : ∃ z ∈ uIcc x y, L y-L x = z*dq x y := by
    by_cases e : x = y
    · subst y
      exact ⟨x,left_mem_uIcc,by simp [dq]⟩
    refine ⟨(L y-L x)/dq x y,?_,(div_mul_cancel₀ _ (sub_ne_zero.mpr
        (F_strict.injective.ne (Ne.symm e)))).symm⟩
    have a := bend_nn x y
    have b := bend_nn y x
    unfold dq
    unfold bend at *
    rcases lt_or_gt_of_ne e with h|h
    · rw [uIcc_of_le h.le,mem_Icc,le_div_iff₀ (sub_pos.mpr (F_strict h)),
          div_le_iff₀ (sub_pos.mpr (F_strict h))]
      constructor <;> linarith
    rw [uIcc_of_ge h.le,mem_Icc,le_div_iff_of_neg (sub_neg.mpr (F_strict h)),
        div_le_iff_of_neg (sub_neg.mpr (F_strict h))]
    constructor <;> linarith

theorem density_secant (x y : ℝ) : ∃ z ∈ uIcc x y, dq x y = sourcePDF z*(y-x) := by
    by_cases e : y = x
    · subst y
      exact ⟨x,left_mem_uIcc,by simp [dq]⟩
    obtain ⟨z,h,p⟩ := between F_deriv e
    rw [slope_def_field] at p
    exact ⟨z,h,((eq_div_iff (sub_ne_zero.mpr e)).mp p).symm⟩

theorem compare_both {f d : ℝ → ℝ} {x y : ℝ} (p : ∀ z, HasDerivAt f (d z) z)
        (h : ∀ z ∈ uIcc x y, 0 ≤ d z*(y-x)) : f x ≤ f y := by
    by_cases e : y = x
    · rw [e]
    obtain ⟨z,hz,j⟩ := between p e
    rw [slope_def_field] at j
    exact sub_nonneg.mp (((eq_div_iff (sub_ne_zero.mpr e)).mp j) ▸ h z hz)

theorem same_order {x y z : ℝ} (p : z ∈ uIcc x y) : 0 ≤ (z-x)*(y-x) := by
    rcases le_total x y with h|h
    · rw [uIcc_of_le h] at p
      exact mul_nonneg (sub_nonneg.mpr p.1) (sub_nonneg.mpr h)
    rw [uIcc_of_ge h] at p
    exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr p.2) (sub_nonpos.mpr h)

theorem bend_deriv (x z : ℝ) :
        HasDerivAt (bend x) ((z-x)*sourcePDF z) z := by
    apply (((L_deriv z).sub_const _).sub (((F_deriv z).sub_const _).const_mul x)).congr_deriv
    ring

theorem bend_physical {x y b : ℝ} (p : ∀ z ∈ uIcc x y, b ≤ sourcePDF z) :
        b*(y-x)^2 ≤ 2*bend x y := by
    let f (z : ℝ) := 2*bend x z - b*(z-x)^2
    have d (z : ℝ) : HasDerivAt f (2*(z-x)*(sourcePDF z-b)) z := by
        apply (((bend_deriv x z).const_mul 2).sub
            ((((hasDerivAt_id' z).sub_const x).pow 2).const_mul b)).congr_deriv
        norm_num
        ring
    have h : f x ≤ f y := compare_both d fun z hz => by
        linarith only [mul_nonneg (same_order hz) (sub_nonneg.mpr (p z hz))]
    have e : f x = 0 := by simp [f,bend]
    rw [e] at h
    exact sub_nonneg.mp h

theorem bend_probability {x y b : ℝ} (p : ∀ z ∈ uIcc x y, sourcePDF z ≤ b) :
        dq x y^2 ≤ 2*b*bend x y := by
    let f (z : ℝ) := 2*b*bend x z - dq x z^2
    have d (z : ℝ) : HasDerivAt f (2*(b*(z-x)-dq x z)*sourcePDF z) z := by
        apply (((bend_deriv x z).const_mul (2*b)).sub
            (((F_deriv z).sub_const (F x)).pow 2)).congr_deriv
        unfold dq
        norm_num
        ring
    have h : f x ≤ f y := compare_both d fun z hz => by
        obtain ⟨t,ht,j⟩ := density_secant x z
        rw [j]
        have w := p t (uIcc_subset_uIcc left_mem_uIcc hz ht)
        linarith only [mul_nonneg (mul_nonneg (same_order hz) (sub_nonneg.mpr w))
            (sourcePDF_pos z).le]
    have e : f x = 0 := by simp [f,bend,dq]
    rw [e] at h
    exact sub_nonneg.mp h

end Cal

end

end Witsenhausen.Anchor
