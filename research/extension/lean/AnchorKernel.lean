import AnchorIndividual

/-! The displacement kernel for bounded populations. The observation
integral is relative to the standard Gaussian. Translation and reflection
preserve the kernel provided the tests undergo the same change of frame. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable (A : Cloud) (a b : ℝ)

def invW (y : ℝ) := (A.weight y)⁻¹

def score (x y : ℝ) := (1 + (x-A.predict y)*(y-x))*tilt x y

def product (x u y : ℝ) := A.score x y * A.score u y * A.invW y

def kernel (x u : ℝ) := ∫ y, A.product x u y ∂noise

theorem invW_pos (y : ℝ) : 0 < A.invW y := inv_pos.mpr (A.weight_pos y)

theorem invW_deriv (y : ℝ) : HasDerivAt A.invW (-(A.predict y * A.invW y)) y := by
    apply ((A.weight_deriv y).inv (A.weight_pos y).ne').congr_deriv
    unfold invW
    have := (A.weight_pos y).ne'
    field_simp

@[fun_prop] theorem invW_continuous : Continuous A.invW :=
    continuous_iff_continuousAt.mpr fun y => (A.invW_deriv y).continuousAt

@[fun_prop] theorem product_continuous : Continuous (A.product a b) := by
    unfold product score tilt
    fun_prop

theorem kernel_comm : A.kernel a b = A.kernel b a := by
    unfold kernel product
    simp_rw [mul_comm (A.score a _) (A.score b _)]

theorem kernel_mirror : A.mirror.kernel (-a) (-b) = A.kernel a b := by
    rw [kernel,kernel,← symmetric_integral (A.mirror.product_continuous (-a) (-b)).measurable]
    apply integral_congr_ae
    filter_upwards with y
    simp only [product,score,predict_mirror,reflect,invW,weight,den_mirror,
        neg_neg,phi_even,tilt,neg_mul_neg,neg_sq]
    ring

theorem tilt_shift (x y : ℝ) : tilt (x-a) y * tilt a (a+y) = tilt x (a+y) := by
    rw [tilt,tilt,tilt,← Real.exp_add]
    congr 1
    ring

theorem kernel_rebase (x : ℝ) : (A.rebase x).kernel (a-x) (b-x) = A.kernel a b := by
    have e : (A.rebase x).product (a-x) (b-x) =
            fun y => A.product a b (x+y) / tilt x (x+y) := by
        ext y
        have t : tilt (a-x) y = tilt a (x+y) / tilt x (x+y) :=
            (eq_div_iff (tilt_pos _ _).ne').mpr (tilt_shift x a y)
        have u : tilt (b-x) y = tilt b (x+y) / tilt x (x+y) :=
            (eq_div_iff (tilt_pos _ _).ne').mpr (tilt_shift x b y)
        have w : phi y = phi (x+y)*tilt x (x+y) := by
            rw [← phi_tilt,add_sub_cancel_left]
        simp only [product,score,predict_rebase,err,invW,weight,den_rebase,t,u]
        rw [w,show y-(a-x) = x+y-a by ring,show y-(b-x) = x+y-b by ring,
            sub_sub_sub_cancel_right,sub_sub_sub_cancel_right]
        have := (tilt_pos x (x+y)).ne'
        field_simp
    rw [kernel,e,← smooth_eq (f := fun y => A.product a b y / tilt x y) _ x,smooth,kernel]
    · apply integral_congr_ae
      filter_upwards with y
      exact div_mul_cancel₀ _ (tilt_pos _ _).ne'
    · exact (A.product_continuous a b).measurable.div (tilt_measurable x)

variable {A} {l r : ℝ}

theorem Within.inv_bound (w : A.Within l r) :
        Moderate A.invW := by
    have t : Moderate (fun y => (Real.exp (A.center^2 + A.variance/2) / A.mass) *
            tilt (-A.center) y) := (moderate_const _).mul (moderate_tilt _)
    obtain ⟨c,d,k,e⟩ := t.bound
    refine ⟨A.invW_continuous.measurable,c,d,k,fun y => ?_⟩
    refine le_trans ?_ (e y)
    rw [abs_of_pos (A.invW_pos _)]
    refine le_trans ?_ (le_abs_self _)
    have p : 0 < A.mass := A.mass_pos
    have q := w.den_lower y
    rw [phi_tilt] at q
    rw [invW,weight,inv_div,div_le_iff₀ (A.den_pos y)]
    apply le_trans _ (mul_le_mul_of_nonneg_left q
        (by have := tilt_pos (-A.center) y; positivity))
    apply le_of_eq
    unfold tilt
    field_simp
    simp only [mul_assoc,← Real.exp_add]
    ring_nf
    simp

theorem Within.score_mod (w : A.Within l r) (x : ℝ) : Moderate (A.score x) :=
    ((moderate_const 1).add (((moderate_const x).sub w.bounded_predict).mul
        (moderate_id.sub (moderate_const x)))).mul (moderate_tilt x)

theorem Within.product_mod (w : A.Within l r) (x u : ℝ) : Moderate (A.product x u) :=
    ((w.score_mod x).mul (w.score_mod u)).mul w.inv_bound

end Cloud

end

end Witsenhausen.Anchor
