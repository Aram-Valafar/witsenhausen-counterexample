import AnchorCloud

/-! Unconditional and conditional moments on a bounded population. The
same statements apply to subpopulations at their original masses. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A : Cloud} {l r s : ℝ}

def center (A : Cloud) := (∫ u, u ∂A.μ) / A.mass
def variance (A : Cloud) := (∫ u, (u-A.center)^2 ∂A.μ) / A.mass

structure Within (A : Cloud) (l r : ℝ) : Prop where
    lt : l ≤ r
    bound : ∀ᵐ u ∂A.μ, u ∈ Icc l r

theorem mass_mul_center (A : Cloud) : A.mass * A.center = ∫ u, u ∂A.μ :=
    mul_div_cancel₀ _ A.mass_pos.ne'

theorem mass_mul_variance (A : Cloud) : A.mass * A.variance =
        ∫ u, (u-A.center)^2 ∂A.μ := mul_div_cancel₀ _ A.mass_pos.ne'

theorem variance_nn (A : Cloud) : 0 ≤ A.variance :=
    div_nonneg (integral_nonneg fun _ => sq_nonneg _) A.mass_pos.le

theorem integral_const_mass (A : Cloud) (k : ℝ) : (∫ _ : ℝ, k ∂A.μ) = A.mass * k := by
    rw [integral_const,smul_eq_mul]
    rfl

theorem Within.integrable (w : Within A l r) {f : ℝ → ℝ} (k : Continuous f) :
        Integrable f A.μ := by
    obtain ⟨C,h⟩ := (isCompact_Icc (a := l) (b := r)).exists_bound_of_continuousOn
        k.continuousOn
    exact Integrable.of_bound k.aestronglyMeasurable C (w.bound.mono h)

theorem Within.int (w : Within A l r) : Integrable (fun u => u) A.μ :=
    w.integrable continuous_id

theorem Within.center (w : Within A l r) : A.center ∈ Icc l r := by
    constructor
    · apply le_of_mul_le_mul_left _ A.mass_pos
      rw [A.mass_mul_center,← A.integral_const_mass]
      exact integral_mono_ae (integrable_const _) w.int (w.bound.mono fun _ h => h.1)
    · apply le_of_mul_le_mul_left _ A.mass_pos
      rw [A.mass_mul_center,← A.integral_const_mass]
      exact integral_mono_ae w.int (integrable_const _) (w.bound.mono fun _ h => h.2)

theorem Within.shifted (w : Within A l r) (x : ℝ) :
        (∫ u, (u-x)^2 ∂A.μ) = A.mass*(A.variance + (A.center-x)^2) := by
    have e (u : ℝ) : (u-x)^2 = (u-A.center)^2 + 2*(A.center-x)*u + (x^2-A.center^2) :=
        by ring
    have i : Integrable (fun u => (u-A.center)^2) A.μ := w.integrable (by fun_prop)
    have j := w.int.const_mul (2*(A.center-x))
    simp_rw [e]
    rw [integral_add (show Integrable (fun u => (u-A.center)^2+2*(A.center-x)*u) A.μ
            from i.add j) (integrable_const _),integral_add i j,integral_const_mul,
        ← A.mass_mul_center,← A.mass_mul_variance,integral_const_mass]
    ring

theorem Within.variance_le (w : Within A l r) : A.variance ≤ (r-l)^2/4 := by
    have i : Integrable (fun u => (u-(l+r)/2)^2) A.μ := w.integrable (by fun_prop)
    have t := integral_mono_ae i (integrable_const ((r-l)^2/4)) (w.bound.mono fun u h =>
        by nlinarith [mul_nonneg (sub_nonneg.mpr h.1) (sub_nonneg.mpr h.2)])
    rw [w.shifted,integral_const_mass,mul_le_mul_iff_right₀ A.mass_pos] at t
    linarith [sq_nonneg (A.center-(l+r)/2)]

theorem predict_le (A : Cloud) (h : ∀ᵐ t ∂A.μ, t ≤ r) (y : ℝ) : A.predict y ≤ r := by
    apply le_of_mul_le_mul_left _ (A.den_pos y)
    rw [A.den_mul,mul_comm (A.den _),← raw_const]
    exact A.raw_mono moderate_id (moderate_const _) h

theorem le_predict (A : Cloud) (h : ∀ᵐ t ∂A.μ, l ≤ t) (y : ℝ) : l ≤ A.predict y := by
    apply le_of_mul_le_mul_left _ (A.den_pos y)
    rw [A.den_mul,mul_comm (A.den _),← raw_const]
    exact A.raw_mono (moderate_const _) moderate_id h

theorem Within.predict (w : Within A l r) (y : ℝ) : A.predict y ∈ Icc l r :=
    ⟨A.le_predict (w.bound.mono fun _ h => h.1) y,A.predict_le (w.bound.mono fun _ h => h.2) y⟩

theorem raw_square (A : Cloud) (y c : ℝ) :
        A.raw (fun t => (t-c)^2) y = A.den y * (A.spread y + (A.predict y-c)^2) := by
    rw [show (fun t : ℝ => (t-c)^2) = fun t => t^2 - 2*c*t + c^2 from
        funext fun t => by ring,A.raw_add ((moderate_pow 2).sub
            ((moderate_const _).mul moderate_id)) (moderate_const _),
        A.raw_sub (moderate_pow _) ((moderate_const _).mul moderate_id),
        raw_scale,raw_const,← A.den_mul_second]
    change _ - 2*c*A.num y + _ = _
    rw [← A.den_mul]
    unfold spread
    ring

theorem spread_nn (A : Cloud) (y : ℝ) : 0 ≤ A.spread y := by
    have t : 0 ≤ A.raw (fun u => (u-A.predict y)^2) y :=
        integral_nonneg fun _ => mul_nonneg (sq_nonneg _) (phi_pos _).le
    simpa [raw_square, (A.den_pos y).le, mul_nonneg_iff_of_pos_left (A.den_pos y)] using t

theorem predict_mono (A : Cloud) : Monotone A.predict := by
    apply monotone_of_deriv_nonneg (fun x => (A.predict_deriv x).differentiableAt)
    intro x
    rw [(A.predict_deriv x).deriv]
    exact A.spread_nn x

theorem Within.spread (w : Within A l r) (y : ℝ) : A.spread y ≤ (r-l)^2/4 := by
    have i := A.raw_mono (moderate_id.sub (moderate_const ((l+r)/2))).sq
        (moderate_const ((r-l)^2/4)) (y := y) (w.bound.mono fun u h =>
            by nlinarith [mul_nonneg (sub_nonneg.mpr h.1) (sub_nonneg.mpr h.2)])
    rw [raw_square,raw_const,mul_comm _ (A.den y),mul_le_mul_iff_right₀ (A.den_pos y)] at i
    linarith [sq_nonneg (A.predict y-(l+r)/2)]

theorem Within.increment (w : Within A l r) {x y : ℝ} (h : x ≤ y) :
        A.predict y - A.predict x ≤ (r-l)^2/4 * (y-x) := by
    apply (convex_univ (𝕜 := ℝ)).image_sub_le_mul_sub_of_deriv_le
        A.predict_continuous.continuousOn
        (fun t _ => (A.predict_deriv t).differentiableAt.differentiableWithinAt)
        _ x (mem_univ _) y (mem_univ _) h
    intro t _
    rw [(A.predict_deriv t).deriv]
    exact w.spread t

theorem Within.bounded_predict (w : Within A l r) : Moderate A.predict := by
    apply Moderate.bounded A.predict_continuous.measurable (max (-l) r)
    intro y
    obtain ⟨a,b⟩ := w.predict y
    exact abs_le.mpr ⟨(neg_le_neg (le_max_left _ _)).trans (by simpa),b.trans (le_max_right _ _)⟩

theorem Within.bounded_spread (w : Within A l r) : Moderate A.spread := by
    apply Moderate.bounded A.spread_continuous.measurable ((r-l)^2/4)
    intro y
    rw [abs_of_nonneg (A.spread_nn y)]
    exact w.spread y

theorem raw_cube (A : Cloud) (y : ℝ) :
        A.raw (fun t => (t-A.predict y)^3) y = A.den y * A.skew y := by
    let c := A.predict y
    have e : (fun t : ℝ => (t-c)^3) = fun t => t^3 - 3*c*t^2 + 3*c^2*t - c^3 :=
        funext fun _ => by ring
    have i := (moderate_const (3*c)).mul (moderate_pow 2)
    have j := (moderate_const (3*c^2)).mul moderate_id
    change A.raw (fun t => (t-c)^3) y = _
    rw [e,A.raw_sub (((moderate_pow 3).sub i).add j) (moderate_const _),
        A.raw_add ((moderate_pow 3).sub i) j,A.raw_sub (moderate_pow 3) i,
        raw_scale,raw_scale,raw_const,← den_mul_third,← den_mul_second]
    rw [show A.raw (fun t => t) y = A.num y by rfl,← A.den_mul]
    unfold c skew
    ring

theorem Within.abs_centered (w : Within A l r) (y : ℝ) :
        ∀ᵐ t ∂A.μ, |t-A.predict y| ≤ r-l := by
    filter_upwards [w.bound] with t ht
    obtain ⟨a,b⟩ := w.predict y
    exact abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩

theorem Within.skew_bound (w : Within A l r) (y : ℝ) :
        |A.skew y| ≤ (r-l)*A.spread y := by
    let u (t : ℝ) := t-A.predict y
    have h : Moderate u := moderate_id.sub (moderate_const _)
    have k : Moderate (fun t => u t^3) := by
        simpa only [pow_succ _ 2] using h.sq.mul h
    have i := (moderate_const (r-l)).mul h.sq
    have j := (moderate_const (-(r-l))).mul h.sq
    have pt (t : ℝ) (ht : |u t| ≤ r-l) : -(r-l)*u t^2 ≤ u t^3 ∧ u t^3 ≤ (r-l)*u t^2 := by
        rw [pow_succ _ 2, mul_comm (u t ^ 2)]
        exact ⟨mul_le_mul_of_nonneg_right (abs_le.mp ht).1 (sq_nonneg _),
            mul_le_mul_of_nonneg_right (abs_le.mp ht).2 (sq_nonneg _)⟩
    have a := A.raw_mono j k (y := y) ((w.abs_centered y).mono fun t ht => (pt t ht).1)
    have b := A.raw_mono k i (y := y) ((w.abs_centered y).mono fun t ht => (pt t ht).2)
    unfold u at a b
    rw [raw_cube,raw_scale,raw_square,sub_self,zero_pow (by decide : 2 ≠ 0),add_zero] at a b
    apply abs_le.mpr
    constructor <;> apply le_of_mul_le_mul_left _ (A.den_pos y) <;> linarith

theorem Within.bounded_skew (w : Within A l r) : Moderate A.skew := by
    have third : Continuous A.third := by
        have h : Continuous (A.raw fun t => t^3) :=
            continuous_iff_continuousAt.mpr fun y => (A.raw_deriv (moderate_pow 3) y).continuousAt
        exact h.div A.den_continuous (fun y => (A.den_pos y).ne')
    have second : Continuous A.second :=
        continuous_iff_continuousAt.mpr fun y => (A.second_deriv y).continuousAt
    exact Moderate.bounded (by unfold skew; fun_prop) ((r-l)*((r-l)^2/4)) fun y =>
        (w.skew_bound y).trans (mul_le_mul_of_nonneg_left (w.spread y)
            (sub_nonneg.mpr w.lt))

theorem den_upper (A : Cloud) (y : ℝ) : A.den y ≤ A.mass * phi (y-A.predict y) := by
    let u := A.predict y
    have bound (x : ℝ) : phi (y-x) + (y-u)*(u * phi (y-x) - x * phi (y-x))
            ≤ phi (y-u) := by
        rw [phi_exp (y-x), phi_exp (y-u)]
        have a := tangent_exp (-((y-x)^2 / 2)) (-((y-u)^2 / 2)) ((y-u)*(u-x))
            (by nlinarith [sq_nonneg (u-x)])
        exact le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left a (phi_pos 0).le)
    have k := A.den_int y
    have n := A.num_int y
    have c := ((k.const_mul u).sub' n).const_mul (y-u)
    have v := integral_mono (k.add c) (integrable_const _) bound
    simp only [Pi.add_apply] at v
    rw [integral_add k c,integral_const_mul,integral_sub (k.const_mul u) n,integral_const_mul,
        integral_const_mass] at v
    change A.den y + (y-u)*(u*A.den y - A.num y) ≤ _ at v
    rw [mul_comm u,A.den_mul,sub_self,mul_zero,add_zero] at v
    exact v

theorem Within.den_lower (w : Within A l r) (y : ℝ) :
        A.mass * (phi (y-A.center)*Real.exp (-(A.variance/2))) ≤ A.den y := by
    let M := (y-A.center)^2+A.variance
    let c := phi (y-A.center)*Real.exp (-(A.variance/2))
    have i : Integrable (fun t => (t-y)^2) A.μ := w.integrable (by fun_prop)
    have j := ((integrable_const (μ := A.μ) (M/2+1)).sub' (i.div_const 2)).const_mul c
    have e (t : ℝ) : c*(M/2+1-(t-y)^2/2) ≤ phi (y-t) := by
        unfold c
        rw [phi_exp (y-A.center),phi_exp (y-t),mul_assoc (phi 0),← Real.exp_add,mul_assoc]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        rw [show M/2+1-(t-y)^2/2 = M/2-(t-y)^2/2+1 by ring]
        exact tangent_exp
            (-((y-A.center)^2/2) + -(A.variance/2)) (-((y-t)^2/2))
            (M/2-(t-y)^2/2) (by unfold M; linarith)
    have k := integral_mono j (A.den_int _) e
    rw [integral_const_mul,integral_sub (integrable_const _) (i.div_const 2),integral_div,
        w.shifted,integral_const_mass] at k
    change A.mass*c ≤ _
    unfold M at k
    exact le_trans (le_of_eq (by ring)) k

end Cloud

end

end Witsenhausen.Anchor
