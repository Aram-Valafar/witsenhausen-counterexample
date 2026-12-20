import AnchorShift

/-! The revealed single-population estimates, including the two distinct
coefficients for end bands and for variance removed by rank projection. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def varCap : ℝ := 0.362^2/12

structure IndividualCells : Prop where
    tilt : ∀ x : ℝ, |x| ≤ 0.362 → Real.exp (x^2)-1 ≤ 1.08*x^2
    var : ∀ v ∈ Icc (0:ℝ) varCap, Real.exp (v/2)*v*1.08 ≤ 0.011908
    bill : ∀ v ∈ Icc (0:ℝ) varCap, ∀ d ∈ Icc (0:ℝ) 0.362,
        v*Real.exp (v/2+d^2)*(2+d*Real.sqrt (1+d^2)) ≤ 0.03

theorem tilt_one (x : ℝ) : (∫ z, tilt x z ∂noise) = 1 := by
    simpa only [smooth,one_mul,integral_const,measureReal_univ_eq_one,one_smul] using
        smooth_eq (measurable_const (a := (1:ℝ))) x

theorem tilt_variation (x : ℝ) : (∫ z, (tilt x z - 1)^2 ∂noise) = Real.exp (x^2)-1 := by
    have t (z : ℝ) : (tilt x z - 1)^2 = Real.exp (x^2)*tilt (2*x) z - 2*tilt x z + 1 := by
        have e : tilt x z ^ 2 = Real.exp (x^2)*tilt (2*x) z := by
            rw [tilt,tilt,pow_two,← Real.exp_add,← Real.exp_add]
            congr 1
            ring
        linarith only [e]
    have i := ((moderate_tilt (2*x)).integrable 0 1).const_mul (Real.exp (x^2))
    have j := ((moderate_tilt x).integrable 0 1).const_mul 2
    simp_rw [t]
    rw [integral_add (i.sub' j) (integrable_const _),integral_sub i j,integral_const_mul,
        integral_const_mul,tilt_one,tilt_one,integral_const,measureReal_univ_eq_one,one_smul]
    ring

namespace Cloud

variable {A : Cloud} {l r : ℝ}

theorem Within.weight_floor (w : A.Within l r) (c : A.center = 0) (y : ℝ) :
        A.mass ≤ Real.exp (A.variance/2)*A.weight y := by
    have t := w.den_lower y
    rw [c,sub_zero,Real.exp_neg] at t
    rw [weight,← mul_div_assoc,le_div_iff₀ (phi_pos _)]
    rw [← mul_assoc, ← div_eq_mul_inv,div_le_iff₀ (Real.exp_pos _)] at t
    simpa only [mul_comm] using t

theorem Within.saved (w : A.Within l r) :
        A.area (fun _ => 0) = A.D + ∫ z, A.weight z * A.predict z ^ 2 ∂noise ∧
        Integrable (fun z => A.weight z * A.predict z ^ 2) noise := by
    obtain ⟨i,p⟩ := w.charge_integral (moderate_const 0)
    obtain ⟨j,q⟩ := w.charge_integral w.bounded_predict
    have e : (fun z => A.weight z * A.predict z ^ 2) =
            fun z => A.charge z 0 - A.charge z (A.predict z) := by
        ext z
        unfold charge
        ring
    rw [D,p,q,e,integral_sub i j]
    exact ⟨by ring,i.sub' j⟩

theorem zero_area (c : A.center = 0) :
        A.area (fun _ => 0) = A.mass*A.variance := by
    unfold area
    rw [mass_mul_variance,c]
    simp [risk,integral_const,measureReal_univ_eq_one]

theorem Within.charge_debit (w : A.Within l r) (c : A.center = 0)
        (p : 0 < A.variance) (y : ℝ) :
        A.weight y * A.predict y ^ 2 ≤ ∫ x,
            Real.exp (A.variance/2)*A.variance * (tilt x y-1)^2 ∂A.μ := by
    let h := A.predict y
    let V := A.variance
    let E := Real.exp (V/2)
    have ep : 0 < E := Real.exp_pos _
    have vp : 0 < V := p
    have o (x : ℝ) :
            2*E*V*h*(x*tilt x y - x) ≤ h^2*x^2 + (E*V)^2*(tilt x y-1)^2 := by
        nlinarith only [sq_nonneg (h*x-E*V*(tilt x y-1))]
    have i : Integrable (fun x => x*tilt x y) A.μ := w.integrable (by unfold tilt; fun_prop)
    have j : Integrable (fun x => x^2) A.μ := w.integrable (by fun_prop)
    have k : Integrable (fun x => (tilt x y-1)^2) A.μ := w.integrable (by unfold tilt; fun_prop)
    have v := integral_mono ((i.sub' w.int).const_mul _)
        ((j.const_mul _).add (k.const_mul _)) o
    simp only [Pi.add_apply] at v
    have b : (∫ x, x^2 ∂A.μ) = A.mass*V := by
        rw [show V = A.variance from rfl, mass_mul_variance,c]
        simp
    rw [integral_const_mul,integral_sub i w.int,← weight_num,← mass_mul_center,c,
        integral_add (j.const_mul _) (k.const_mul _),integral_const_mul,
        integral_const_mul,b] at v
    rw [integral_const_mul]
    have f : A.mass ≤ E*A.weight y := w.weight_floor c _
    have z := mul_le_mul_of_nonneg_right f (mul_nonneg (sq_nonneg h) vp.le)
    change A.weight y*h^2 ≤ E*V * _
    apply le_of_mul_le_mul_left _ (mul_pos ep vp)
    change 2*E*V*h*(A.weight y*h-A.mass*0) ≤ _ at v
    linarith only [z,v]

theorem D_nn (A : Cloud) : 0 ≤ A.D := integral_nonneg (risk_nonneg _)

theorem Within.individual_zero (w : A.Within l r) (c : A.center = 0)
        (b : IndividualCells) (h : r-l ≤ 0.362) (m : A.variance ≤ varCap) :
        0.988092*(A.mass*A.variance) ≤ A.D := by
    rcases A.variance_nn.eq_or_lt with e|e
    · rw [← e,mul_zero,mul_zero]
      exact A.D_nn
    let t := Real.exp (A.variance/2)*A.variance
    let F (z x : ℝ) := t*(tilt x z-1)^2
    have p : 0 < t := mul_pos (Real.exp_pos _) e
    have i : Integrable (fun x => t*1.08*x^2) A.μ := w.integrable (by fun_prop)
    have o := swap_le (u := F) w.saved.2 i
        (fun z => mul_nonneg (A.weight_pos _).le (sq_nonneg _)) (fun x => by positivity)
        (by unfold uncurry F tilt; fun_prop)
        (fun z x => mul_nonneg p.le (sq_nonneg _))
        (fun z => w.integrable (by unfold F tilt; fun_prop))
        (fun x => ((((moderate_tilt x).sub (moderate_const _)).sq).integrable _ _).const_mul _)
        (w.charge_debit c e)
    have a : ∀ᵐ x ∂A.μ, (∫ z, F z x ∂noise) ≤ t*1.08*x^2 := by
        filter_upwards [w.abs_displacement] with x hx
        rw [c,sub_zero] at hx
        unfold F
        rw [integral_const_mul,tilt_variation,mul_assoc t 1.08]
        exact mul_le_mul_of_nonneg_left (b.tilt _ (hx.trans h)) p.le
    have q := o a
    have z : (∫ x, x^2 ∂A.μ) = A.mass*A.variance := by
        rw [mass_mul_variance,c]
        simp
    rw [integral_const_mul,z] at q
    have f : t*1.08 ≤ 0.011908 := b.var _ ⟨e.le,m⟩
    have j := w.saved.1
    rw [zero_area c] at j
    linarith only [j,q.trans (mul_le_mul_of_nonneg_right f (mul_pos A.mass_pos e).le)]

theorem Within.individual (w : A.Within l r) (b : IndividualCells)
        (h : r-l ≤ 0.362) (m : A.variance ≤ varCap) :
        0.988092*(A.mass*A.variance) ≤ A.D := by
    have e := (w.rebase A.center).individual_zero (by rw [w.center_rebase,sub_self])
        b (by linarith) (by rw [w.variance_rebase]; exact m)
    rwa [mass_rebase,w.variance_rebase,w.D_rebase] at e

theorem Within.revealed_convex (w : A.Within l r) (b : IndividualCells)
        (h : r-l ≤ 0.362) (m : A.variance ≤ varCap) :
        ConvexOn ℝ (Icc l r) (fun x => risk A.predict x - 0.97*x^2) := by
    have p (x : ℝ) : HasDerivAt (fun x => risk A.predict x - 0.97*x^2)
            (velocity A.predict x - 1.94*x) x := by
        apply ((risk_deriv w.bounded_predict x).sub
            (((hasDerivAt_id' x).pow 2).const_mul 0.97)).congr_deriv
        norm_num
        ring
    have q (x : ℝ) : HasDerivAt (fun x => velocity A.predict x - 1.94*x)
            (curvature A.predict x - 1.94) x := by
        simpa only [mul_one] using (velocity_deriv w.bounded_predict x).sub
            ((hasDerivAt_id' x).const_mul 1.94)
    apply convex_slope p q
    intro x hx
    have f := w.loss_variance hx
    have n := b.bill _ ⟨A.variance_nn,m⟩ _ ⟨sub_nonneg.mpr w.lt,h⟩
    have e : curvature A.predict x / 2 = 1 + A.loss x := curvature_psi w.bounded_predict x
    linarith only [f,n,e]

theorem Compression.individual {B : Cloud} (h : Compression A B l r) (b : IndividualCells)
        (z : r-l ≤ 0.362) (m : A.variance ≤ varCap) :
        B.D + 0.97*((∫ x, x^2 ∂A.μ)-(∫ x, x^2 ∂B.μ)) ≤ A.D := by
    have r := h.old.bounded_predict
    have j := h.lower _ ((risk_differentiable r).continuous.sub (by fun_prop))
        (h.old.revealed_convex b z m)
    rw [integral_sub (h.new.area_int r) (h.new.integrable (by fun_prop)),
        integral_sub (h.old.area_int r) (h.old.integrable (by fun_prop)),
        integral_const_mul,integral_const_mul] at j
    have e := h.new.optimal r
    unfold D area at *
    linarith only [j,e]

end Cloud

end

end Witsenhausen.Anchor
