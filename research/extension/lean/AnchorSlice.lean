import AnchorExit

/-! A single exterior cell consists of two source endpoints, the two
signal intervals at their jumps, two risk values and two moments.
No function or sequence of source cuts is part of this cell. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {s g : ℝ → ℝ} {a b c k : ℝ}

theorem Cloud.Within.variance_product {A : Cloud} (w : A.Within a b) :
        A.variance ≤ (b-A.center)*(A.center-a) := by
    have z : Integrable (fun u => (u-A.center)^2) A.μ := w.integrable (by fun_prop)
    have h : Integrable (fun x => (b+a-2*A.center)*x + (A.center^2-a*b)) A.μ :=
        (w.int.const_mul _).add (integrable_const _)
    have t := integral_mono_ae z h (w.bound.mono fun x hx =>
        by nlinarith only [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)])
    rw [integral_add (w.int.const_mul _) (integrable_const _),integral_const_mul,
        ← A.mass_mul_variance,← A.mass_mul_center,integral_const_mass] at t
    apply le_of_mul_le_mul_left _ A.mass_pos
    exact t.trans_eq (by ring)

structure Slice where
    a : ℝ
    b : ℝ
    c : ℝ
    prev : ℝ
    l : ℝ
    r : ℝ
    u : ℝ
    base : ℝ
    h : ℝ
    mean : ℝ
    variance : ℝ

namespace Slice

variable (q : Slice)

def price := (q.u-q.b)^2/25 + q.h

def history (prior : Option (ℝ × ℝ)) : History :=
    ⟨q.a,q.b,q.prev,q.l,q.r,q.mean,q.variance,prior⟩

structure Checks (prior : Option (ℝ × ℝ)) : Prop where
    ordered : q.a < q.b
    gap : q.prev < q.l
    start : q.l ≤ q.c
    stop : q.c ≤ q.r
    jump : q.r < q.u
    average : q.mean ∈ Icc q.l q.r
    var_nn : 0 ≤ q.variance
    variance_cap : q.variance ≤ (q.r-q.mean)*(q.mean-q.l)
    base_nn : 0 ≤ q.base
    risk_nn : 0 ≤ q.h
    price_upper : q.price ≤ (q.c-q.b)^2/25 + q.base
    price_lower : (q.r-q.b)^2/25 ≤ q.price
    binary : ∀ w : ℝ, 0 ≤ w → cross (q.u-q.c) w 1 ≤ w*q.base + q.h
    tie : (q.u-q.r)^2/100 + cross (q.u-q.r) 1 1/2 ≤ q.price
    test : (q.history prior).NoGain q.u q.h

end Slice

def sliceOf (s g : ℝ → ℝ) (m : Monotone s) (e : a < b) (c : ℝ) : Slice :=
    let A := middlePop m.measurable e
    ⟨a,b,c,leftLim s a,rightLim s a,leftLim s b,rightLim s b,
        risk g c,risk g (rightLim s b),A.center,A.variance⟩

theorem price_eq (f : Facing s g) (e : a < b) (c : ℝ) :
        (sliceOf s g f.response.monotone e c).price = envelope s g b :=
    (f.response.value_at (f.response.right f.moderate b)).symm

theorem checks (f : Facing s g) (e : a < b) (j : Jump s a) (y : Jump s b)
        (t : c ∈ Icc (rightLim s a) (leftLim s b)) {p : Option (ℝ × ℝ)}
        (pr : ∀ x d, p = some (x,d) → x < a ∧ leftLim s x ≤ d) :
        (sliceOf s g f.response.monotone e c).Checks p := by
    have w := pop_support f.response.monotone e
    have l := f.response.left f.moderate b
    have r := f.response.right f.moderate b
    have h := l (rightLim s b)
    have z := r (leftLim s b)
    refine ⟨e,j,t.1,t.2,y,w.center,variance_nn _,w.variance_product,risk_nonneg _ _,
        risk_nonneg _ _,r c,?_,?_,?_,?_⟩
    · simp only [sliceOf,Slice.price]
      unfold conditional at h
      linarith [risk_nonneg g (leftLim s b)]
    · intro u hu
      simpa only [sliceOf,one_mul] using full_price f.moderate (t.2.trans y.le) hu zero_le_one
    · simp only [sliceOf,Slice.price]
      unfold conditional at h z
      nlinarith [full_price f.moderate y.le zero_le_one zero_le_one,
          sq_nonneg (leftLim s b + rightLim s b - 2*b)]
    · exact no_gain f ⟨e,le_rfl,le_rfl,le_rfl,rfl,rfl,pr⟩ r

def moment (a b : ℝ) (f : ℝ → ℝ) := ∫⁻ x in Ioo a b, ENNReal.ofReal (f x) ∂source

theorem moment_dom {p : ℝ → ℝ} (m : Monotone s) (e : a < b) (j : Continuous p)
        {v : ℝ → ℝ} (l : ∀ x ∈ Ioo a b, p (s x) ≤ v x) :
        ENNReal.ofReal (∫ u, p u ∂(middlePop m.measurable e).μ) ≤ moment a b v := by
    have i : IntegrableOn (fun x => p (s x)) (Ioo a b) source :=
        ((pop_support m e).integrable j).comp_measurable m.measurable
    rw [population_integral _ _ j.measurable]
    have v' : IntegrableOn (fun x => max (p (s x)) 0) (Ioo a b) source :=
        i.integrable.sup (integrable_const _)
    apply (ENNReal.ofReal_le_ofReal
        (integral_mono i.integrable v'.integrable (fun x => le_max_left _ _))).trans
    rw [ofReal_integral_eq_lintegral_ofReal v'.integrable (.of_forall fun _ => le_max_right _ _)]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    rw [ENNReal.ofReal_max,ENNReal.ofReal_zero]
    exact max_le (ENNReal.ofReal_le_ofReal (l x hx)) bot_le

theorem moment_lin {p : ℝ → ℝ} (m : Monotone s) (e : a < b)
        (l : ∀ x ∈ Ioo a b, s x-c ≤ p x) (j : 0 ≤ k)
        (bnd : moment a b p ≤ ENNReal.ofReal (source.real (Ioo a b)*k)) :
        (middlePop m.measurable e).center-c ≤ k := by
    have w := pop_support m e
    have d := (moment_dom (p := fun u => u-c) m e (by fun_prop) l).trans bnd
    rw [ENNReal.ofReal_le_ofReal_iff (mul_nonneg (source_Ioo e).le j),
        integral_sub w.int (integrable_const _),← Cloud.mass_mul_center,
        Cloud.integral_const_mass,population_mass,← mul_sub] at d
    exact (mul_le_mul_iff_right₀ (source_Ioo e)).mp d

theorem moment_neg {p : ℝ → ℝ} (m : Monotone s) (e : a < b)
        (l : ∀ x ∈ Ioo a b, c-s x ≤ p x) (j : 0 ≤ k)
        (bnd : moment a b p ≤ ENNReal.ofReal (source.real (Ioo a b)*k)) :
        c-(middlePop m.measurable e).center ≤ k := by
    have w := pop_support m e
    have d := (moment_dom (p := fun u => c-u) m e (by fun_prop) l).trans bnd
    rw [ENNReal.ofReal_le_ofReal_iff (mul_nonneg (source_Ioo e).le j),
        integral_sub (integrable_const _) w.int,← Cloud.mass_mul_center,
        Cloud.integral_const_mass,population_mass,← mul_sub] at d
    exact (mul_le_mul_iff_right₀ (source_Ioo e)).mp d

theorem moment_sq {p : ℝ → ℝ} (m : Monotone s) (e : a < b)
        (l : ∀ x ∈ Ioo a b, (s x-c)^2 ≤ p x) (j : 0 ≤ k)
        (bnd : moment a b p ≤ ENNReal.ofReal (source.real (Ioo a b)*k)) :
        let A := middlePop m.measurable e
        A.variance + (A.center-c)^2 ≤ k := by
    have w := pop_support m e
    have d := (moment_dom (p := fun u => (u-c)^2) m e (by fun_prop) l).trans bnd
    rw [ENNReal.ofReal_le_ofReal_iff (mul_nonneg (source_Ioo e).le j),
        w.shifted,population_mass] at d
    exact (mul_le_mul_iff_right₀ (source_Ioo e)).mp d

end

end Witsenhausen.Anchor
