import AnchorKernelMoment

/-! Lower on the same-band kernel before adding a neighboring population.
A single polynomial minorant combines the two moment inequalities. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

def alphaK : ℝ := 2*0.935239*(2*0.968-1)
def betaK : ℝ := 2*0.935239*0.968^2+0.032761

theorem bare_minor {b y g v : ℝ} (q : b^2 ≤ 0.032761) (w : v ≤ 0.032761) :
        0.84135 + ((y+g)*(alphaK*y - betaK*(y+g)) - (alphaK-betaK*(1+v))) ≤
            bare b y g := by
    have f := mul_nonneg (sub_nonneg.mpr q) (sq_nonneg (y+g))
    have j := sq_nonneg (y-0.968*(y+g))
    have i := sq_nonneg (1-b^2-y*g-0.935239)
    unfold alphaK betaK bare
    linarith only [q,w,f,i,j]

variable {A : Cloud} {l r : ℝ}

theorem weight_integral (A : Cloud) : (∫ y, A.weight y ∂noise) = A.mass := by
    have meas : Measurable (uncurry tilt) := by unfold uncurry tilt; fun_prop
    have t : Integrable (uncurry tilt) (A.μ.prod noise) := by
        refine (integrable_prod_iff meas.aestronglyMeasurable).mpr ⟨.of_forall fun a =>
            (moderate_tilt a).integrable _ _,?_⟩
        simp_rw [show ∀ x y, ‖uncurry tilt (x,y)‖ = tilt x y from fun x y =>
            Real.norm_of_nonneg (tilt_pos x y).le,tilt_one]
        exact integrable_const _
    simp_rw [weight_eq]
    rw [← integral_integral_swap t]
    simp_rw [tilt_one,integral_const_mass,mul_one]

theorem Within.inv_total (h : A.Within l r) :
        1 ≤ A.mass * ∫ y, A.invW y ∂noise := by
    have p := A.mass_pos
    have k (y : ℝ) : 2-A.weight y / A.mass ≤ A.mass*A.invW y := by
        have m := A.weight_pos y
        unfold invW
        field_simp
        nlinarith only [sq_nonneg (A.mass-A.weight y)]
    have e := integral_mono
        ((integrable_const _).sub' ((h.moderate_weight.integrable 0 1).div_const _))
        ((h.inv_bound.integrable 0 1).const_mul _) k
    rw [integral_sub (integrable_const _) ((h.moderate_weight.integrable 0 1).div_const _),
        integral_const,measureReal_univ_eq_one,one_smul,integral_div,A.weight_integral,
        div_self p.ne',integral_const_mul] at e
    linarith only [e]

theorem Within.single_kernel (w : A.Within l r) {b : ℝ} (e : b^2 ≤ 0.032761)
        (a : r-l ≤ 0.362) : 0.813 ≤ A.mass * A.kernel (-b) b := by
    let f (y : ℝ) := alphaK*y - betaK*(y+A.predict y)
    let g (y : ℝ) := alphaK - betaK*(1+A.spread y)
    have p : Moderate f := ((moderate_const _).mul moderate_id).sub
        ((moderate_const _).mul (moderate_id.add w.bounded_predict))
    have q : Moderate g := (moderate_const _).sub
        ((moderate_const _).mul ((moderate_const _).add w.bounded_spread))
    have d (y : ℝ) : HasDerivAt f (g y) y := by
        have j := hasDerivAt_id' y
        apply ((j.const_mul alphaK).sub ((j.add (A.predict_deriv y)).const_mul betaK)).congr_deriv
        simp [g]
    obtain ⟨i,z⟩ := w.drift_zero p q d
    have j := (w.inv_bound.integrable 0 1).const_mul 0.84135
    have t := (w.bare_mod b).integrable 0 1
    have o (y : ℝ) : 0.84135*A.invW y + A.drift f g y ≤
            bare b y (A.predict y)*A.invW y := by
        have h : A.spread y ≤ 0.032761 := by
            have l := pow_le_pow_left₀ (sub_nonneg.mpr w.lt) a 2
            linarith only [l,w.spread y]
        unfold drift f g
        rw [← add_mul]
        exact mul_le_mul_of_nonneg_right (bare_minor e h) (A.invW_pos _).le
    have low := integral_mono (j.add i) t o
    simp only [Pi.add_apply] at low
    rw [integral_add j i,z,add_zero,integral_const_mul] at low
    have s := mul_le_mul_of_nonneg_left low A.mass_pos.le
    have E := Real.add_one_le_exp (-(b^2))
    rw [kernel_bare,mul_left_comm]
    apply le_trans (b := (1-0.032761)*0.84135) (by norm_num)
    exact mul_le_mul (by linarith only [e,E]) (by linarith only [s,w.inv_total])
        (by norm_num) (Real.exp_pos _).le

end Cloud

end

end Witsenhausen.Anchor
