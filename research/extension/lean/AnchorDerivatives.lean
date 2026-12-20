import AnchorCompact
import Contact

/-! Action derivatives in coordinates centered at the action. Integrability
is proved before any cancellation of signed moments. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {f g : ℝ → ℝ}

theorem Moderate.translate (h : Moderate f) (a : ℝ) : Moderate (fun z => f (a+z)) := by
    obtain ⟨c,d,hc,k⟩ := h.bound
    refine ⟨h.measurable.comp (measurable_const.add measurable_id),
        c * Real.exp (|d| * |a|), |d|, by positivity, fun x => (k _).trans ?_⟩
    rw [mul_assoc, ← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ hc
    apply Real.exp_le_exp.mpr
    rw [← mul_add]
    exact mul_le_mul (le_abs_self _) (abs_add_le _ _) (abs_nonneg _) (abs_nonneg _)

theorem Moderate.reflect (h : Moderate f) : Moderate (Anchor.reflect f) := by
    obtain ⟨c,d,hc,k⟩ := h.bound
    refine ⟨measurable_reflect h.measurable,c,d,hc,fun x => ?_⟩
    simpa only [Anchor.reflect, abs_neg] using k (-x)

theorem Moderate.add (h : Moderate f) (k : Moderate g) : Moderate (fun y => f y + g y) := by
    simpa only [zero_sub, sub_neg_eq_add] using h.sub ((moderate_const 0).sub k)

def err (g : ℝ → ℝ) (a z : ℝ) := g (a+z) - a

theorem Moderate.err (h : Moderate g) (a : ℝ) : Moderate (Anchor.err g a) :=
    (h.translate a).sub (moderate_const a)

def velocity (g : ℝ → ℝ) := deriv (risk g)
def curvature (g : ℝ → ℝ) := deriv (velocity g)

theorem risk_deriv (h : Moderate g) (a : ℝ) :
        HasDerivAt (risk g) (velocity g a) a :=
    (risk_differentiable h a).hasDerivAt

def first (f : ℝ → ℝ) (x : ℝ) := smooth (fun y => y*f y) x - x*smooth f x

theorem first_deriv (h : Moderate f) (a : ℝ) : HasDerivAt (first f)
        (first (fun y => y*f y) a - (smooth f a + a * first f a)) a := by
    apply ((smooth_deriv (moderate_id.mul h) a).sub
        ((hasDerivAt_id' a).mul (smooth_deriv h a))).congr_deriv
    rw [one_mul]
    rfl

theorem velocity_formula (h : Moderate g) :
        velocity g = fun a => first (fun y => g y^2) a -
            2*(smooth g a + a*first g a) + 2*a := by
    funext a
    unfold velocity
    rw [risk_formula h]
    have d := hasDerivAt_id' a
    apply HasDerivAt.deriv
    apply (((smooth_deriv h.sq a).sub
        ((d.const_mul 2).mul (smooth_deriv h a))).add (d.pow 2)).congr_deriv
    norm_num [first]
    ring

theorem velocity_deriv (h : Moderate g) (a : ℝ) :
        HasDerivAt (velocity g) (curvature g a) a := by
    unfold curvature
    apply DifferentiableAt.hasDerivAt
    rw [velocity_formula h]
    exact ((((first_deriv h.sq a).sub (((smooth_deriv h a).add
        ((hasDerivAt_id' a).mul (first_deriv h a))).const_mul 2)).add
        ((hasDerivAt_id' a).const_mul 2))).differentiableAt

theorem risk_err (g : ℝ → ℝ) (a : ℝ) :
        risk (err g a) = fun x => risk g (a+x) := by
    funext x
    unfold risk err
    simp_rw [add_assoc, sub_sub]

theorem velocity_err (h : Moderate g) (a : ℝ) :
        velocity (err g a) = fun x => velocity g (a+x) := by
    funext x
    exact (risk_deriv (h.err a) x).unique (by
        rw [risk_err]
        exact (risk_deriv h (a+x)).comp_const_add a x)

theorem curvature_err (h : Moderate g) (a : ℝ) :
        curvature (err g a) = fun x => curvature g (a+x) := by
    funext x
    exact (velocity_deriv (h.err a) x).unique (by
        rw [velocity_err h]
        exact (velocity_deriv h (a+x)).comp_const_add a x)

theorem smooth_zero (f : ℝ → ℝ) : smooth f 0 = ∫ y, f y ∂noise := by
    simp [smooth, tilt]

theorem velocity_zero (h : Moderate f) : velocity f 0 =
        ∫ z, z*f z^2 - 2*f z ∂noise := by
    rw [velocity_formula h, integral_sub ((moderate_id.mul h.sq).integrable _ _)
        ((h.integrable _ _).const_mul _), integral_const_mul]
    simp [first, smooth_zero]

theorem curvature_zero (h : Moderate f) : curvature f 0 =
        ∫ z, z*(z*f z^2) - f z^2 - 4*(z*f z) + 2 ∂noise := by
    have a := (moderate_id.mul (moderate_id.mul h.sq)).integrable 0 1
    have b := h.sq.integrable 0 1
    have c := ((moderate_id.mul h).integrable 0 1).const_mul (4:ℝ)
    have u := hasDerivAt_id' (0:ℝ)
    have e := (((first_deriv h.sq 0).sub (((smooth_deriv h 0).add
        (u.mul (first_deriv h 0))).const_mul 2)).add (u.const_mul 2)).deriv
    unfold curvature
    rw [velocity_formula h]
    refine e.trans ?_
    rw [integral_add ((a.sub' b).sub' c) (integrable_const _),
        integral_sub (a.sub' b) c, integral_sub a b, integral_const_mul, integral_const,
        measureReal_univ_eq_one, one_smul]
    simp [first, smooth_zero]
    ring

theorem velocity_integral (h : Moderate g) (a : ℝ) :
        velocity g a = ∫ z, z*(err g a z)^2 - 2*err g a z ∂noise := by
    simp only [← velocity_zero (h.err a), velocity_err h, add_zero]

theorem curvature_integral (h : Moderate g) (a : ℝ) :
        curvature g a =
        ∫ z, z*(z*(err g a z)^2) - (err g a z)^2 - 4*(z*err g a z) + 2 ∂noise := by
    simp only [← curvature_zero (h.err a), curvature_err h, add_zero]

end

end Witsenhausen.Anchor
