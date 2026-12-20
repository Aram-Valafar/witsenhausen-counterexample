import AnchorStripContraction

/-! A direct bound for the individual Bayes cost of the raised strip.
The small second moment suffices for the variance coefficient 0.03845.
Both exponential comparisons are internal. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud

variable {B : Cloud} {l r : ℝ}

theorem saving {x v : ℝ} (p : v ∈ Icc (0:ℝ) 0.005) (h : |x| ≤ 0.412) :
        Real.exp (v/2)*v*(Real.exp (x^2)-1) ≤ 0.007*x^2 := by
    have t := p.1
    have j : x^2 ≤ 0.17 := by
        have u := pow_le_pow_left₀ (abs_nonneg x) h 2
        rw [sq_abs] at u
        linarith only [u]
    have a : Real.exp (v/2) ≤ 1.01 := by
        refine (Real.exp_bound_div_one_sub_of_interval (by positivity) (by linarith [p.2])).trans ?_
        rw [div_le_iff₀ (by linarith [p.2])]
        linarith [p.2]
    have b : Real.exp (x^2)-1 ≤ 1.25*x^2 := by
        rw [sub_le_iff_le_add]
        refine (Real.exp_bound_div_one_sub_of_interval (by positivity) (by linarith)).trans ?_
        rw [div_le_iff₀ (by linarith)]
        linarith only [mul_le_mul_of_nonneg_right j (sq_nonneg x),sq_nonneg x]
    have g := mul_le_mul a p.2 t (by norm_num)
    linarith only [mul_le_mul_of_nonneg_left b (mul_nonneg (Real.exp_pos (v/2)).le t),
        mul_le_mul_of_nonneg_right g (sq_nonneg x),sq_nonneg x]

theorem saved_zero (w : B.Within l r) (c : B.center = 0)
        (h : r-l ≤ 0.412) (m : B.variance ≤ 0.005) :
        0.993*(B.mass*B.variance) ≤ B.D := by
    rcases B.variance_nn.eq_or_lt with e|e
    · rw [← e,mul_zero,mul_zero]
      exact B.D_nn
    let t := Real.exp (B.variance/2)*B.variance
    let F (z x : ℝ) := t*(tilt x z-1)^2
    have p : 0 < t := mul_pos (Real.exp_pos _) e
    have i : Integrable (fun x => 0.007*x^2) B.μ := w.integrable (by fun_prop)
    have o := swap_le (u := F) w.saved.2 i
        (fun z => mul_nonneg (B.weight_pos _).le (sq_nonneg _)) (fun x => by positivity)
        (by unfold uncurry F tilt; fun_prop)
        (fun z x => mul_nonneg p.le (sq_nonneg _))
        (fun z => w.integrable (by unfold F tilt; fun_prop))
        (fun x => ((((moderate_tilt x).sub (moderate_const _)).sq).integrable _ _).const_mul _)
        (w.charge_debit c e)
    have q := o (by
        filter_upwards [w.abs_displacement] with x hx
        rw [c,sub_zero] at hx
        unfold F
        rw [integral_const_mul,tilt_variation]
        exact saving ⟨e.le,m⟩ (hx.trans h))
    have z : (∫ x, x^2 ∂B.μ) = B.mass*B.variance := by
        rw [mass_mul_variance,c]
        simp
    rw [integral_const_mul,z] at q
    have j := w.saved.1
    rw [zero_area c] at j
    linarith only [j,q]

theorem individual (w : B.Within l r) (h : r-l ≤ 0.412) (m : B.variance ≤ 0.005) :
        0.993*(B.mass*B.variance) ≤ B.D := by
    have t := saved_zero (w.rebase B.center) (by rw [w.center_rebase,sub_self])
        (by linarith) (by rw [w.variance_rebase]; exact m)
    rwa [mass_rebase,w.variance_rebase,w.D_rebase] at t

theorem restore {q : ℝ} (p : 0 < q) (w : B.Within l r) (h : r-l ≤ 0.412)
        (m : B.variance ≤ 0.005) : 0.993*B.variance ≤ (raised B p).D/q := by
    have t := individual (raised_within w p) h (by rw [raised_variance]; exact m)
    rw [raised_mass,raised_variance] at t
    exact (le_div_iff₀ p).mpr (by linarith only [t])

theorem centered (x u : ℝ) :
        0.03845*x^2 ≤ (u-x)^2/25 + 0.993*u^2 := by
    linarith only [sq_nonneg (1.033*u-0.04*x),sq_nonneg x]

end StripPrice

end

end Witsenhausen.Anchor
