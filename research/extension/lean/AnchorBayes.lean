import AnchorGeometry

/-! Basic Gaussian observation calculus for arbitrary Borel signals. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ}

@[fun_prop] theorem continuous_phi : Continuous phi := by
    unfold phi gaussianPDFReal
    fun_prop

@[fun_prop] theorem measurable_phi : Measurable phi := continuous_phi.measurable

theorem phi_pos (x : ℝ) : 0 < phi x := gaussianPDFReal_pos 0 1 x one_ne_zero

theorem phi_exp (x : ℝ) : phi x = phi 0 * Real.exp (-(x^2/2)) := by
    unfold phi gaussianPDFReal
    simp only [sub_zero, NNReal.coe_one, mul_one, zero_pow (by decide : 2 ≠ 0),
        neg_zero, zero_div, Real.exp_zero, neg_div]

theorem phi_le (x : ℝ) : phi x ≤ phi 0 := by
    rw [phi_exp x]
    refine mul_le_of_le_one_right (phi_pos _).le (Real.exp_le_one_iff.mpr ?_)
    linarith [sq_nonneg x]

theorem phi_weighted (x : ℝ) : |x| * phi x ≤ phi 0 := by
    rw [phi_exp x, mul_left_comm, Real.exp_neg, ← div_eq_mul_inv]
    refine mul_le_of_le_one_right (phi_pos _).le ((div_le_one (Real.exp_pos _)).mpr ?_)
    exact (show |x| ≤ x^2/2+1 by nlinarith [sq_abs x, sq_nonneg (|x|-1)]).trans
        (Real.add_one_le_exp _)

theorem signal_weighted (y a : ℝ) :
        ‖a * phi (y-a)‖ ≤ (|y|+1) * phi 0 := by
    have u := abs_sub y (y-a)
    rw [sub_sub_cancel] at u
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (phi_pos _)]
    refine (mul_le_mul_of_nonneg_right u (phi_pos _).le).trans ?_
    rw [add_mul, add_mul, one_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left (phi_le _) (abs_nonneg _)) (phi_weighted _)

def density (s : ℝ → ℝ) (y : ℝ) := ∫ x, phi (y - s x) ∂source
def numerator (s : ℝ → ℝ) (y : ℝ) := ∫ x, s x * phi (y - s x) ∂source

theorem kernel_integrable (hs : Measurable s) (y : ℝ) :
        Integrable (fun x => phi (y - s x)) source := by
    refine Integrable.of_bound (by fun_prop) (phi 0) (Eventually.of_forall fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_pos (phi_pos _)]
    exact phi_le _

theorem numerator_integrable (hs : Measurable s) (y : ℝ) :
        Integrable (fun x => s x * phi (y - s x)) source :=
    Integrable.of_bound (by fun_prop) _ (Eventually.of_forall fun _ => signal_weighted y _)

theorem density_pos (hs : Measurable s) (y : ℝ) : 0 < density s y := by
    apply (integral_pos_iff_support_of_nonneg (fun x => (phi_pos _).le)
        (kernel_integrable hs y)).mpr
    have eq : support (fun x => phi (y - s x)) = univ :=
        eq_univ_of_forall fun x => (phi_pos _).ne'
    rw [eq, measure_univ]
    exact one_pos

theorem density_mul_posterior (hs : Measurable s) (y : ℝ) :
        density s y * posterior s y = numerator s y :=
    mul_div_cancel₀ _ (density_pos hs y).ne'

theorem posterior_limit {f : ℕ → ℝ → ℝ} {y : ℕ → ℝ} {z : ℝ} (hf : ∀ n, Measurable (f n))
        (hs : Measurable s) (h : ∀ᵐ x ∂source, Tendsto (fun n => f n x) atTop (𝓝 (s x)))
        (hy : Tendsto y atTop (𝓝 z)) :
        Tendsto (fun n => posterior (f n) (y n)) atTop (𝓝 (posterior s z)) := by
    obtain ⟨b,hb⟩ := hy.abs.bddAbove_range
    have obs : ∀ᵐ x ∂source, Tendsto (fun n => phi (y n - f n x)) atTop
            (𝓝 (phi (z - s x))) := by
        filter_upwards [h] with x hx
        exact (continuous_phi.tendsto _).comp (hy.sub hx)
    have dn : Tendsto (fun n => density (f n) (y n)) atTop (𝓝 (density s z)) := by
        refine tendsto_integral_of_dominated_convergence (fun _ => phi 0)
            (fun n => (kernel_integrable (hf n) _).aestronglyMeasurable) (integrable_const _)
            (fun n => Eventually.of_forall fun x => ?_) obs
        rw [Real.norm_eq_abs, abs_of_pos (phi_pos _)]
        exact phi_le _
    have nm : Tendsto (fun n => numerator (f n) (y n)) atTop (𝓝 (numerator s z)) := by
        refine tendsto_integral_of_dominated_convergence (fun _ => (b+1)*phi 0)
            (fun n => (numerator_integrable (hf n) _).aestronglyMeasurable) (integrable_const _)
            (fun n => Eventually.of_forall fun x => ?_) ?_
        · exact (signal_weighted _ _).trans (mul_le_mul_of_nonneg_right
              (add_le_add_right (hb (mem_range_self n)) _) (phi_pos 0).le)
        · filter_upwards [h, obs] with x hx hφ
          exact hx.mul hφ
    exact nm.div dn (density_pos hs z).ne'

theorem posterior_continuous (hs : Measurable s) : Continuous (posterior s) := by
    apply continuous_iff_seqContinuous.mpr
    intro u x h
    exact posterior_limit (f := fun _ => s) (fun _ => hs) hs
        (Eventually.of_forall fun _ => tendsto_const_nhds) h

/-- An exponential tangent comparison used in both Jensen inequalities. -/
theorem tangent_exp (x y u : ℝ) (h : u ≤ y - x) :
        Real.exp x * (u+1) ≤ Real.exp y := by
    have a := (Real.add_one_le_exp u).trans (Real.exp_le_exp.mpr h)
    rw [Real.exp_sub] at a
    rw [mul_comm]
    exact (le_div_iff₀ (Real.exp_pos _)).mp a

theorem density_lower (hs : Measurable s) (hsq : Integrable (fun x => s x ^ 2) source)
        (y : ℝ) :
        phi 0 * Real.exp (-(y^2 + ∫ x, s x ^ 2 ∂source)) ≤ density s y := by
    let m := ∫ x, s x ^ 2 ∂source
    let c := phi 0 * Real.exp (-(y^2 + m))
    have h : Integrable (fun x => m - s x^2 + 1) source :=
        ((integrable_const m).sub hsq).add (integrable_const 1)
    have bound (x : ℝ) : c * (m - s x^2 + 1) ≤ phi (y - s x) := by
        unfold c
        rw [phi_exp (y - s x), mul_assoc]
        refine mul_le_mul_of_nonneg_left (tangent_exp _ _ _ ?_) (phi_pos 0).le
        nlinarith [sq_nonneg (y+s x)]
    have v := integral_mono (h.const_mul c) (kernel_integrable hs y) bound
    have i : (∫ x, (m - s x^2 + 1) ∂source) = 1 := by
        have sm : Integrable (fun x => m - s x^2) source := (integrable_const m).sub hsq
        rw [integral_add sm (integrable_const 1),
            integral_sub (integrable_const m) hsq]
        simp [m]
    rw [integral_const_mul, i, mul_one] at v
    exact v

theorem density_upper (hs : Measurable s) (y : ℝ) :
        density s y ≤ phi (y - posterior s y) := by
    let u := posterior s y
    have bound (x : ℝ) : phi (y - s x) + (y-u)*(u * phi (y - s x) - s x * phi (y - s x))
            ≤ phi (y-u) := by
        rw [phi_exp (y-s x), phi_exp (y-u)]
        have a := tangent_exp (-((y-s x)^2 / 2)) (-((y-u)^2 / 2)) ((y-u)*(u-s x))
            (by nlinarith [sq_nonneg (u-s x)])
        exact le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left a (phi_pos 0).le)
    have k := kernel_integrable hs y
    have n := numerator_integrable hs y
    have c : Integrable (fun x => (y-u)*(u * phi (y - s x) - s x * phi (y - s x))) source :=
        ((k.const_mul u).sub n).const_mul (y-u)
    have v := integral_mono (k.add c) (integrable_const _) bound
    simp only [Pi.add_apply] at v
    rw [integral_add k c, integral_const_mul, integral_sub (k.const_mul u) n,
        integral_const_mul, integral_const, measureReal_univ_eq_one, one_smul] at v
    change density s y + (y-u)*(u*density s y - numerator s y) ≤ _ at v
    rw [mul_comm u, show density s y * u = numerator s y from density_mul_posterior hs y,
        sub_self, mul_zero, add_zero] at v
    exact v

theorem posterior_distance (hs : Measurable s) (hsq : Integrable (fun x => s x ^ 2) source)
        (y : ℝ) :
        (posterior s y - y)^2 ≤ 2 * (y^2 + ∫ x, s x ^ 2 ∂source) := by
    have v := (density_lower hs hsq y).trans (density_upper hs y)
    rw [phi_exp (y - posterior s y), mul_le_mul_iff_right₀ (phi_pos 0), Real.exp_le_exp] at v
    nlinarith only [v]

theorem posterior_growth (hs : Measurable s) (hsq : Integrable (fun x => s x ^ 2) source) :
        LinearGrowth (posterior s) := by
    let m := ∫ x, s x ^ 2 ∂source
    have hm : 0 ≤ m := integral_nonneg fun _ => sq_nonneg _
    refine ⟨3 + m, fun y => ?_⟩
    have b : |posterior s y - y| ≤ 2*|y| + m + 1 := by
        have v := posterior_distance hs hsq y
        change (posterior s y - y)^2 ≤ 2*(y^2 + m) at v
        apply le_of_sq_le_sq _ (by positivity)
        rw [sq_abs]
        nlinarith [sq_abs y, sq_nonneg m, sq_nonneg y, abs_nonneg y,
            mul_nonneg (abs_nonneg y) hm]
    have a := abs_add_le (posterior s y - y) y
    rw [sub_add_cancel] at a
    nlinarith [mul_nonneg hm (abs_nonneg y)]

end

end Witsenhausen.Anchor
