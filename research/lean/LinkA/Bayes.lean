import LinkA.Posterior

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal BigOperators

namespace Witsenhausen

variable {ι : Type*} [Fintype ι] [Nonempty ι]

theorem atom_density (p s y : ℝ) :
    p*gaussianPDFReal s 1 y = gaussianPDFReal 0 1 y*atom p s y := by
  unfold gaussianPDFReal atom
  simp only [NNReal.coe_one, mul_one, sub_zero]
  rw [show -(y-s)^2/2 = -y^2/2+(s*y-s^2/2) by ring, Real.exp_add]
  ring

theorem posterior_balance_point {p s : ι → ℝ} (hp : ∀ i, 0 < p i) (y : ℝ) :
    ∑ i, p i*gaussianPDFReal (s i) 1 y*(post p s y-s i)^2 =
      ∑ i, p i*gaussianPDFReal (s i) 1 y*deriv (post p s) y := by
  let u := post p s y
  let w := fun i ↦ atom (p i) (s i) y
  let M₂ := ∑ i, (s i)^2*w i
  have hd : deriv (post p s) y = M₂/den p s y - u^2 :=
    (posterior_deriv univ p s y (den_pos hp _ _).ne').deriv
  have moment := post_normal (s := s) hp y
  change u * den p s y = ∑ i, s i*w i at moment
  have split (i) : w i*(u-s i)^2 = u^2*w i-2*u*(s i*w i)+(s i)^2*w i := by ring
  simp_rw [atom_density, mul_assoc, ← mul_sum]
  congr 1
  change ∑ i, w i*(u-s i)^2 = ∑ i, w i*deriv (post p s) y
  simp_rw [split, sum_add_distrib,sum_sub_distrib, ← mul_sum, ← sum_mul]
  change u^2*den p s y-2*u*(∑ i, s i*w i)+M₂ = den p s y*deriv (post p s) y
  rw [← moment,hd]
  field_simp [(den_pos hp _ _).ne']
  ring

noncomputable def decoderLoss (s : ℝ) (g : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ y, ENNReal.ofReal ((g y-s)^2) ∂gaussianReal s 1

theorem decoderLoss_shift {g : ℝ → ℝ} (hg : Measurable g) (s : ℝ) :
    decoderLoss s g = ∫⁻ z, ENNReal.ofReal ((g (s+z)-s)^2) ∂gaussianReal 0 1 := by
  have hm := gaussianReal_map_add_const (μ := 0) (v := 1) s
  rw [zero_add] at hm
  rw [decoderLoss, ← hm, lintegral_map (by fun_prop) (by fun_prop)]
  simp only [add_comm s]

/-- Physical observation density times the sum of square losses. -/
theorem integrated_bayes {p s : ι → ℝ} (hp : ∀ i, 0 < p i) {g : ℝ → ℝ} (hg : Measurable g) :
    ∑ i, ENNReal.ofReal (p i)*decoderLoss (s i) (post p s) ≤
      ∑ i, ENNReal.ofReal (p i)*decoderLoss (s i) g := by
  let dens := fun i y ↦ p i*gaussianPDFReal (s i) 1 y
  have push (u : ℝ → ℝ) (hu : Measurable u) :
      (∑ i, ENNReal.ofReal (p i)*decoderLoss (s i) u) =
      ∫⁻ y, ENNReal.ofReal (∑ i, dens i y*(u y-s i)^2) := by
    have hdens i y : 0 ≤ dens i y := mul_nonneg (hp i).le (gaussianPDFReal_nonneg _ _ _)
    have hm i : Measurable (fun y ↦ ENNReal.ofReal (dens i y*(u y-s i)^2)) :=
      ENNReal.measurable_ofReal.comp ((measurable_const.mul (measurable_gaussianPDFReal _ _)).mul
        ((hu.sub_const _).pow_const _))
    simp_rw [ENNReal.ofReal_sum_of_nonneg (fun i _ ↦ mul_nonneg (hdens i _) (sq_nonneg _))]
    rw [lintegral_finset_sum univ (fun i _ ↦ hm i)]
    apply sum_congr rfl
    intro i _
    rw [decoderLoss, gaussianReal_of_var_ne_zero _ one_ne_zero,
      lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _) (by fun_prop)]
    simp only [Pi.mul_apply]
    rw [← lintegral_const_mul _ (show Measurable (fun y ↦ gaussianPDF (s i) 1 y*
        ENNReal.ofReal ((u y-s i)^2)) by fun_prop)]
    apply lintegral_congr
    intro y
    dsimp [dens,gaussianPDF]
    rw [ENNReal.ofReal_mul (hdens _ _), ENNReal.ofReal_mul (hp i).le,mul_assoc]
  have hm : Measurable (post p s) := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  rw [push _ hm,push _ hg]
  apply lintegral_mono
  intro y
  apply ENNReal.ofReal_le_ofReal
  dsimp only [dens]
  simp_rw [atom_density, mul_assoc, ← mul_sum]
  apply mul_le_mul_of_nonneg_left _ (gaussianPDFReal_nonneg _ _ _)
  rw [bayes_square hp y (g y)]
  exact le_add_of_nonneg_right (mul_nonneg (den_pos hp _ _).le (sq_nonneg _))

theorem posteriorRisk_integrable {p : ι → ℝ} (hp : ∀ i, 0 < p i) (s : ι → ℝ) (a : ℝ) :
    Integrable (fun z ↦ (post p s (a+z)-a)^2) (gaussianReal 0 1) := by
  let B := ∑ i, |s i|
  have bound j : |s j| ≤ B := single_le_sum (fun i _ ↦ abs_nonneg (s i)) (mem_univ j)
  have h : Continuous (fun z ↦ post p s (a+z)) :=
    (post_cont hp).comp (continuous_const.prodMk (continuous_const.add continuous_id))
  apply (integrable_const ((B+|a|)^2)).mono' ((h.sub continuous_const).pow 2).aestronglyMeasurable
  apply Filter.Eventually.of_forall
  intro z
  rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
  have hd := (abs_sub (post p s (a+z)) a).trans
    (add_le_add_right (post_hull hp B bound _) _)
  exact sq_le_sq' (abs_le.mp hd).1 (abs_le.mp hd).2

/-- The finite minimizer competes with every measurable receiver, including
those with infinite loss. This is the finite variational step needed by transfer. -/
theorem finite_optimal {p : ι → ℝ} (hp : ∀ i, 0 < p i) (x : ι → ℝ) :
    ∃ s : ι → ℝ, ∀ v : ι → ℝ, ∀ g : ℝ → ℝ, Measurable g →
      ENNReal.ofReal (posteriorCost p x s) ≤
        ∑ i, ENNReal.ofReal (p i)*
          (ENNReal.ofReal ((v i-x i)^2/25)+decoderLoss (v i) g) := by
  obtain ⟨s,hs⟩ := posterior_minimizer hp x
  refine ⟨s,?_⟩
  intro v g hg
  apply le_trans (ENNReal.ofReal_le_ofReal (hs v))
  have hm : Measurable (post p v) := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (v,y)))).measurable
  have H i : 0 ≤ ∫ z, (post p v (v i+z)-v i)^2 ∂gaussianReal 0 1 :=
    integral_nonneg fun _ ↦ sq_nonneg _
  unfold posteriorCost
  rw [ENNReal.ofReal_sum_of_nonneg (fun i _ ↦ mul_nonneg (hp i).le (add_nonneg (by positivity) (H i)))]
  have mov (i) : 0 ≤ (v i-x i)^2/25 := by positivity
  simp_rw [ENNReal.ofReal_mul (hp _).le,ENNReal.ofReal_add (mov _) (H _),
    ofReal_integral_eq_lintegral_ofReal (posteriorRisk_integrable hp v _) (Filter.Eventually.of_forall (fun _ ↦ sq_nonneg _)),
    ← decoderLoss_shift hm, mul_add, sum_add_distrib]
  exact add_le_add_left (integrated_bayes hp hg) _

end Witsenhausen
