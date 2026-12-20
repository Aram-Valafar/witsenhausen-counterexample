import AnchorMoments

/-! Variance-sensitive estimates for a revealed population. Tonelli is applied
to a nonnegative majorant before the noise and signal integrations are exchanged. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem swap_le {μ ν : Measure ℝ} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
        {a b : ℝ → ℝ} {u : ℝ → ℝ → ℝ}
        (ai : Integrable a μ) (bi : Integrable b ν) (ap : ∀ x, 0 ≤ a x)
        (bp : ∀ y, 0 ≤ b y) (m : Measurable (uncurry u))
        (p : ∀ x y, 0 ≤ u x y)
        (li : ∀ x, Integrable (u x) ν)
        (ri : ∀ y, Integrable (fun x => u x y) μ)
        (l : ∀ x, a x ≤ ∫ y, u x y ∂ν)
        (r : ∀ᵐ y ∂ν, (∫ x, u x y ∂μ) ≤ b y) :
        (∫ x, a x ∂μ) ≤ ∫ y, b y ∂ν := by
    rw [← ENNReal.ofReal_le_ofReal_iff (integral_nonneg bp),
        ofReal_integral_eq_lintegral_ofReal ai (.of_forall ap),
        ofReal_integral_eq_lintegral_ofReal bi (.of_forall bp)]
    have e := lintegral_lintegral_swap (μ := μ) (ν := ν)
        (f := fun x y => ENNReal.ofReal (u x y)) m.ennreal_ofReal.aemeasurable
    refine le_trans ?_ (e.le.trans ?_)
    · apply lintegral_mono
      intro x
      change ENNReal.ofReal (a x) ≤ ∫⁻ y, ENNReal.ofReal (u x y) ∂ν
      rw [← ofReal_integral_eq_lintegral_ofReal (li x) (.of_forall (p x))]
      exact ENNReal.ofReal_le_ofReal (l x)
    · apply lintegral_mono_ae
      filter_upwards [r] with y hy
      rw [← ofReal_integral_eq_lintegral_ofReal (ri y) (.of_forall fun x => p x y)]
      exact ENNReal.ofReal_le_ofReal hy

theorem noise_second : (∫ z, z^2 ∂noise) = 1 := by
    simpa [pow_two] using stein moderate_id (moderate_const 1) (fun t => hasDerivAt_id' t)

theorem Moderate.abs {f : ℝ → ℝ} (h : Moderate f) : Moderate (fun t => |f t|) := by
    obtain ⟨c,d,hc,u⟩ := h.bound
    exact ⟨h.measurable.abs,c,d,hc,fun t => by simpa using u t⟩

theorem shifted_abs (t : ℝ) : smooth (fun x => |x|) t ≤ Real.sqrt (1+t^2) := by
    let s := Real.sqrt (1+t^2)
    have sp : 0 < s := Real.sqrt_pos_of_pos (by positivity)
    have e : s^2 = 1+t^2 := Real.sq_sqrt (by positivity)
    have i := (moderate_id.abs.shift t).const_mul (2*s)
    have j := (moderate_pow 2).integrable 0 1
    have k := (moderate_id.integrable 0 1).const_mul (2*t)
    have w : Integrable (fun z => z^2 + 2*t*z) noise := j.add k
    have l := w.add (integrable_const (t^2+s^2))
    have u := integral_mono i l (fun z => by
        simp only [Pi.add_apply]
        nlinarith [sq_nonneg (|t+z|-s),sq_abs (t+z)])
    simp only [Pi.add_apply] at u
    rw [integral_const_mul,integral_add w (integrable_const _),integral_add j k,
        integral_const_mul,integral_const,measureReal_univ_eq_one,one_smul,
        noise_second,integral_id_gaussianReal] at u
    rw [smooth_eq moderate_id.abs.measurable]
    apply le_of_mul_le_mul_left _ sp
    change s*_ ≤ s*s
    linarith

namespace Cloud

variable {A : Cloud} {l r v M : ℝ}

def spreadMajor (A : Cloud) (M z t : ℝ) :=
    Real.exp (A.variance/2+M) * (t-A.center)^2 * tilt (t-A.center) z

theorem Within.major_int (w : Within A l r) (M z : ℝ) :
        Integrable (A.spreadMajor M z) A.μ :=
    w.integrable (by unfold spreadMajor tilt; fun_prop)

theorem Within.major (w : Within A l r) (z : ℝ)
        (u : ∀ᵐ t ∂A.μ, (v-A.center)*(t-A.center) ≤ M) :
        A.mass * A.spread (v+z) ≤ ∫ t, A.spreadMajor M z t ∂A.μ := by
    let c := phi (v+z-A.center) * Real.exp (-(A.variance/2))
    have cp : 0 < c := mul_pos (phi_pos _) (Real.exp_pos _)
    apply le_of_mul_le_mul_left _ cp
    have i := A.raw_int (moderate_id.sub (moderate_const A.center)).sq (v+z)
    calc
        _ ≤ A.den (v+z) * A.spread (v+z) := by
            rw [← mul_assoc,mul_comm c]
            exact mul_le_mul_of_nonneg_right (w.den_lower _) (A.spread_nn _)
        _ ≤ A.raw (fun t => (t-A.center)^2) (v+z) := by
            rw [raw_square]
            exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (sq_nonneg _))
                (A.den_pos _).le
        _ ≤ _ := by
            rw [← integral_const_mul]
            apply integral_mono_ae i ((w.major_int M z).const_mul c)
            filter_upwards [u] with t ht
            simp only [c,spreadMajor,tilt]
            rw [phi_exp (v+z-t),phi_exp (v+z-A.center)]
            have k : -((v+z-t)^2/2) ≤ -((v+z-A.center)^2/2) + -(A.variance/2) +
                    (A.variance/2+M) + ((t-A.center)*z - (t-A.center)^2/2) := by linarith
            have y := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr k)
                (mul_nonneg (sq_nonneg (t-A.center)) (phi_pos 0).le)
            simp only [Real.exp_add] at y
            simp only [Real.exp_add]
            linarith

theorem Within.weighted_spread (w : Within A l r)
        (u : ∀ᵐ t ∂A.μ, (v-A.center)*(t-A.center) ≤ M)
        {f : ℝ → ℝ} (hf : Moderate f) (p : ∀ z, 0 ≤ f z)
        {B : ℝ} (hb : 0 ≤ B)
        (e : ∀ᵐ t ∂A.μ, smooth f (t-A.center) ≤ B) :
        (∫ z, f z * A.spread (v+z) ∂noise) ≤
            B * A.variance * Real.exp (A.variance/2+M) := by
    let C := Real.exp (A.variance/2+M)
    have hc : 0 ≤ C := (Real.exp_pos _).le
    let U (z t : ℝ) := f z * A.spreadMajor M z t
    let b (t : ℝ) := (B*C) * (t-A.center)^2
    have i := ((hf.mul ((w.bounded_spread.translate v))).integrable 0 1).const_mul A.mass
    have j : Integrable (fun t => (t-A.center)^2) A.μ := w.integrable (by fun_prop)
    have up (z t : ℝ) : 0 ≤ U z t :=
        mul_nonneg (p z) (mul_nonneg (mul_nonneg hc (sq_nonneg _)) (tilt_pos _ _).le)
    have iu (t : ℝ) : Integrable (fun z => U z t) noise :=
        (hf.mul ((moderate_const _).mul (moderate_tilt _))).integrable _ _
    have ht (z : ℝ) : A.mass*(f z * A.spread (v+z)) ≤ ∫ t, U z t ∂A.μ := by
        unfold U
        rw [integral_const_mul,mul_left_comm]
        exact mul_le_mul_of_nonneg_left (w.major z u) (p z)
    have rgt : ∀ᵐ t ∂A.μ, (∫ z, U z t ∂noise) ≤ b t := by
        filter_upwards [e] with t et
        have eq : (fun z => U z t) =
                fun z => C*(t-A.center)^2*(f z*tilt (t-A.center) z) := by
            ext z
            unfold U spreadMajor C
            ring
        rw [eq,integral_const_mul,← smooth]
        unfold b
        exact (mul_le_mul_of_nonneg_left et (mul_nonneg hc (sq_nonneg _))).trans_eq (by ring)
    have mU : Measurable (uncurry U) := by
        have := hf.measurable
        unfold uncurry U spreadMajor tilt
        fun_prop
    have z := swap_le i (j.const_mul (B*C))
        (fun z => mul_nonneg A.mass_pos.le (mul_nonneg (p z) (A.spread_nn _)))
        (fun t => mul_nonneg (mul_nonneg hb hc) (sq_nonneg _)) mU up
        (fun z => (w.major_int M z).const_mul (f z)) iu ht rgt
    rw [integral_const_mul,integral_const_mul,← A.mass_mul_variance] at z
    apply le_of_mul_le_mul_left _ A.mass_pos
    exact z.trans_eq (by unfold C; ring)

end Cloud

end

end Witsenhausen.Anchor
