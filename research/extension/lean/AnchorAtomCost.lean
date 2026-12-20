import AnchorTame

/-! Single insertion and its first two derivatives. Differentiate at
fixed observation before changing to the reflected noise coordinate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem shift_integral {f : ℝ → ℝ} (m : Measurable f) (u : ℝ) :
        (∫ y, tilt u y * f y ∂noise) = ∫ z, f (u-z) ∂noise := by
    simp_rw [mul_comm (tilt u _)]
    rw [← smooth,smooth_eq m,← symmetric_integral
        (show Measurable (fun z => f (u+z)) by fun_prop) 1]
    simp only [sub_eq_add_neg,noise]

namespace Past

variable (P : Past)

@[fun_prop] theorem share_cont (u : ℝ) : Continuous (P.share u) :=
    P.old.den_continuous.div (show Continuous (P.combined u) by unfold combined; fun_prop)
        (fun _ => (P.positive _ _).ne')

@[fun_prop] theorem pred_cont (u : ℝ) : Continuous (P.pred u) := by
    unfold pred
    fun_prop

@[fun_prop] theorem mod_share (u : ℝ) : Moderate (P.share u) :=
    Moderate.bounded (P.share_cont u).measurable 1 (fun y => by
        rw [abs_of_pos (P.share_bounds _ _).1]
        exact (P.share_bounds _ _).2.le)

@[fun_prop] theorem mod_pred (u : ℝ) : Moderate (P.pred u) :=
    (moderate_const _).sub ((P.mod_share u).mul ((moderate_const _).sub P.old.tame.1))

@[fun_prop] theorem mod_h (u : ℝ) : Moderate (P.h u) := (P.mod_share u).reverse _

@[fun_prop] theorem mod_d (u : ℝ) : Moderate (P.d u) :=
    (moderate_const u).sub (P.old.tame.1.reverse _)

theorem share_deriv (u y : ℝ) : HasDerivAt (fun v => P.share v y)
        ((u-y)*P.share u y*(1-P.share u y)) u := by
    have a := (phi_deriv (y-u)).comp_const_sub y u
    have e := ((a.const_mul P.mass).const_add (P.old.den y))
    apply ((hasDerivAt_const u (P.old.den y)).div e (P.positive u y).ne').congr_deriv
    have p := (P.positive u y).ne'
    unfold share combined at *
    field_simp
    ring

theorem pred_deriv (u y : ℝ) : HasDerivAt (fun v => P.pred v y)
        ((1-P.share u y)*(1+(u-P.pred u y)*(y-u))) u := by
    have i := hasDerivAt_id' u
    apply (i.sub ((P.share_deriv u y).mul (i.sub_const (P.old.predict y)))).congr_deriv
    unfold pred
    ring

def unit (u y : ℝ) := P.share u y*(u-P.old.predict y)^2

def first (u y : ℝ) :=
    let d := u-P.old.predict y
    let h := P.share u y
    2*h*d-(u-y)*h^2*d^2

def second (u y : ℝ) :=
    let d := u-P.old.predict y
    let h := P.share u y
    2*h-4*(u-y)*h^2*d + h^2*((2*h-1)*(u-y)^2-1)*d^2

def A (u : ℝ) := ∫ y, tilt u y * P.unit u y ∂noise
def A₁ (u : ℝ) := ∫ y, tilt u y * P.first u y ∂noise
def A₂ (u : ℝ) := ∫ y, tilt u y * P.second u y ∂noise

theorem unit_bound : Controlled P.unit :=
    (Controlled.share P).mul (Controlled.input.sub (.fixed_of P.old.tame.1)).sq

theorem first_bound : Controlled P.first := by
    have h := Controlled.share P
    have d := Controlled.input.sub (.fixed_of P.old.tame.1)
    have z := Controlled.input.sub (.fixed_of moderate_id)
    exact (((Controlled.const 2).mul h).mul d).sub ((z.mul h.sq).mul d.sq)

theorem second_bound : Controlled P.second := by
    have h := Controlled.share P
    have d := Controlled.input.sub (.fixed_of P.old.tame.1)
    have z := Controlled.input.sub (.fixed_of moderate_id)
    have t := (Controlled.const 2).mul h
    exact (t.sub ((((Controlled.const 4).mul z).mul h.sq).mul d)).add
        ((h.sq.mul ((((t.sub (.const 1)).mul z.sq).sub (.const 1)))).mul d.sq)

theorem deriv_A (u : ℝ) : HasDerivAt P.A (P.A₁ u) u := by
    apply (Controlled.gaussian.mul P.unit_bound).differentiate
        (Controlled.gaussian.mul P.first_bound) _ u
    intro v y
    have d := (hasDerivAt_id' v).sub_const (P.old.predict y)
    apply ((tilt_derivative v y).mul ((P.share_deriv v y).mul (d.pow 2))).congr_deriv
    simp only [first,Pi.mul_apply,Pi.pow_apply]
    ring

theorem deriv_first (u : ℝ) : HasDerivAt P.A₁ (P.A₂ u) u := by
    apply (Controlled.gaussian.mul P.first_bound).differentiate
        (Controlled.gaussian.mul P.second_bound) _ u
    intro v y
    have d := (hasDerivAt_id' v).sub_const (P.old.predict y)
    have z := (hasDerivAt_id' v).sub_const y
    have h := P.share_deriv v y
    have t := ((h.const_mul 2).mul d).sub ((z.mul (h.pow 2)).mul (d.pow 2))
    apply ((tilt_derivative v y).mul t).congr_deriv
    simp only [Pi.sub_apply,Pi.mul_apply,Pi.pow_apply,second]
    ring

theorem formula (u : ℝ) : P.A u = ∫ z, P.h u z * P.d u z^2 ∂noise :=
    shift_integral (P.unit_bound.fixed u) u

theorem first_formula (u : ℝ) :
        P.A₁ u = ∫ z, 2*P.h u z*P.d u z-z*P.h u z^2*P.d u z^2 ∂noise := by
    rw [A₁,shift_integral (P.first_bound.fixed _)]
    simp only [first,h,d,sub_sub_cancel]

theorem second_formula (u : ℝ) :
        P.A₂ u = ∫ z, 2*P.h u z-4*z*P.h u z^2*P.d u z +
            P.h u z^2*((2*P.h u z-1)*z^2-1)*P.d u z^2 ∂noise := by
    rw [A₂,shift_integral (P.second_bound.fixed _)]
    simp only [second,h,d,sub_sub_cancel]

def score (z h d : ℝ) := h*(2+d) + h^2*((z^2-1-z/2)*d^2-(z^3+2*z)*d)

/-- The nonnegative posterior variance term is retained until after
Gaussian integration by parts. -/
theorem score_le (u : ℝ) :
        (∫ z, score z (P.h u z) (P.d u z) ∂noise) ≤ P.A₂ u + P.A₁ u / 2 := by
    let h := P.h u
    let d := P.d u
    let V (z : ℝ) := P.old.spread (u-z)
    let F (z : ℝ) := h z^2*z^2*d z
    let F' (z : ℝ) := h z^2*(2*z*d z + z^2*V z + 2*z^2*d z^2*(1-h z))
    let U (z : ℝ) := 2*h z*d z-z*h z^2*d z^2
    let W (z : ℝ) := 2*h z-4*z*h z^2*d z + h z^2*((2*h z-1)*z^2-1)*d z^2
    have mh : Moderate h := P.mod_h u
    have md : Moderate d := P.mod_d u
    have mv : Moderate V := P.old.tame.2.reverse u
    have f : Moderate F := by unfold F; fun_prop
    have f' : Moderate F' := by unfold F'; fun_prop
    have r (z : ℝ) : HasDerivAt F (F' z) z := by
        have v := (((P.h_deriv u z).pow 2).mul ((hasDerivAt_id' z).pow 2)).mul
            (P.d_deriv u z)
        apply v.congr_deriv
        simp only [F',h,d,V,Pi.pow_apply,Pi.mul_apply]
        ring
    have eq := stein f f' r
    have mU : Moderate U := by unfold U; fun_prop
    have mW : Moderate W := by unfold W; fun_prop
    have mS : Moderate (fun z => score z (h z) (d z)) := by unfold score; fun_prop
    have a := mW.integrable 0 1
    have b := (mU.div_const 2).integrable 0 1
    have c := f'.integrable 0 1
    have e := (moderate_id.mul f).integrable 0 1
    have lower (z : ℝ) : score z (h z) (d z) ≤ W z + U z / 2 + F' z - z*F z := by
        have p : 0 ≤ V z := P.old.spread_nn _
        unfold score W U F' F
        linarith only [show 0 ≤ h z^2*z^2*V z by positivity]
    have t := integral_mono (mS.integrable 0 1) (((a.add b).add c).sub e) lower
    simp only [Pi.add_apply,Pi.sub_apply] at t
    have ab : Integrable (fun y => W y+U y/2) (gaussianReal 0 1) := a.add b
    have abc : Integrable (fun y => W y+U y/2+F' y) (gaussianReal 0 1) := ab.add c
    rw [integral_sub abc e,integral_add ab c,integral_add a b,
        integral_div] at t
    rw [second_formula,first_formula]
    change _ ≤ (∫ z, W z ∂noise) + (∫ z, U z ∂noise)/2
    unfold noise at eq ⊢
    exact t.trans_eq (by rw [eq,add_sub_cancel_right])

end Past

end

end Witsenhausen.Anchor
