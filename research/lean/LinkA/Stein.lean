import LinkA.Bayes

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal NNReal BigOperators
namespace Witsenhausen

theorem normal_integrable {f : ℝ → ℝ} (a : ℝ) :
    Integrable f (gaussianReal a 1) ↔ Integrable (fun y ↦ gaussianPDFReal a 1 y*f y) := by
  rw [gaussianReal_of_var_ne_zero _ one_ne_zero,
    integrable_withDensity_iff_integrable_smul' (measurable_gaussianPDF _ _)
      (Filter.Eventually.of_forall (fun _ ↦ gaussianPDF_lt_top))]
  simp

private theorem phi_deriv (z : ℝ) :
    HasDerivAt (gaussianPDFReal 0 1) (-z*gaussianPDFReal 0 1 z) z := by
  unfold gaussianPDFReal
  simp only [sub_zero, NNReal.coe_one,mul_one]
  convert (((hasDerivAt_pow 2 z).neg.div_const 2).exp.const_mul (Real.sqrt (2*Real.pi))⁻¹) using 1
  dsimp
  ring

/-- Gaussian integration by parts for a bounded differentiable test function
with bounded derivative. The integrability of all three products is proved. -/
theorem normal_stein (u du : ℝ → ℝ) (hd : ∀ z, HasDerivAt u (du z) z)
    (meas : Measurable du) (B D : ℝ) (hb : ∀ z, |u z| ≤ B) (hd' : ∀ z, |du z| ≤ D) :
    (∫ z, du z ∂gaussianReal 0 1) = ∫ z, z*u z ∂gaussianReal 0 1 := by
  have hu : Continuous u := continuous_iff_continuousAt.mpr fun z ↦ (hd z).continuousAt
  have ide : Integrable (fun z : ℝ ↦ z) (gaussianReal 0 1) :=
    (memLp_id_gaussianReal 1).integrable (by norm_num)
  have Iu : Integrable u (gaussianReal 0 1) :=
    (integrable_const B).mono' hu.aestronglyMeasurable (Filter.Eventually.of_forall hb)
  have Id : Integrable du (gaussianReal 0 1) :=
    (integrable_const D).mono' meas.aestronglyMeasurable (Filter.Eventually.of_forall hd')
  have Iz : Integrable (fun z ↦ u z*z) (gaussianReal 0 1) := ide.bdd_mul hu.aestronglyMeasurable ⟨B,hb⟩
  have h := integral_mul_deriv_eq_deriv_mul_of_integrable (u := gaussianPDFReal 0 1)
    (v := u) phi_deriv hd ((normal_integrable 0).mp Id) (by
      have := ((normal_integrable 0).mp Iz).neg
      convert this using 1
      ext z
      dsimp
      ring) ((normal_integrable 0).mp Iu)
  rw [integral_gaussianReal_eq_integral_smul (by norm_num : (1:ℝ≥0) ≠ 0),
    integral_gaussianReal_eq_integral_smul (by norm_num : (1:ℝ≥0) ≠ 0)]
  simp only [smul_eq_mul]
  rw [h,← integral_neg]
  congr 1
  funext z
  ring

variable {ι : Type*} [Fintype ι] [Nonempty ι]

private theorem post_variance_le {p s : ι → ℝ} (hp : ∀ i, 0 < p i)
    (B y : ℝ) (hb : ∀ i, |s i| ≤ B) : |deriv (post p s) y| ≤ B^2 := by
  let w := fun i ↦ atom (p i) (s i) y
  let M := ∑ i, (s i)^2*w i
  let d := den p s y
  let m := post p s y
  have dp : 0 < d := den_pos hp _ _
  have hd : deriv (post p s) y = M/d-m^2 := (posterior_deriv univ p s y dp.ne').deriv
  have hM : 0 ≤ M := sum_nonneg fun i _ ↦ mul_nonneg (sq_nonneg _) (mul_pos (hp i) (Real.exp_pos _)).le
  have cub : M ≤ B^2*d := by
    change _ ≤ _*∑ i, w i
    rw [mul_sum]
    apply sum_le_sum
    intro i _
    exact mul_le_mul_of_nonneg_right (sq_le_sq' (abs_le.mp (hb i)).1 (abs_le.mp (hb i)).2)
      (mul_pos (hp i) (Real.exp_pos _)).le
  have hm := post_hull hp B hb y
  have sm : m^2 ≤ B^2 := sq_le_sq' (abs_le.mp hm).1 (abs_le.mp hm).2
  rw [hd,abs_le]
  constructor
  · linarith [div_nonneg hM dp.le]
  · linarith [(div_le_iff₀ dp).mpr cub,sq_nonneg m]

theorem stein_posterior {p s : ι → ℝ} (hp : ∀ i, 0 < p i) (a : ℝ) :
    (∫ z, deriv (post p s) (a+z) ∂gaussianReal 0 1) =
      ∫ z, z*(post p s (a+z)-a) ∂gaussianReal 0 1 := by
  let B := ∑ i, |s i|
  have hb i : |s i| ≤ B := single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ i)
  refine normal_stein _ _ ?_ ((measurable_deriv (post p s)).comp (measurable_const.add measurable_id))
    (B+|a|) (B^2) ?_ ?_
  · intro z
    have h := posterior_deriv univ p s (a+z) (den_pos hp _ _).ne'
    have h' : HasDerivAt (post p s) (deriv (post p s) (a+z)) (a+z) := h.differentiableAt.hasDerivAt
    simpa using (h'.comp z ((hasDerivAt_id z).const_add a)).sub_const a
  · intro z
    exact (abs_sub _ _).trans (add_le_add_right (post_hull hp B hb _) _)
  · exact fun z ↦ post_variance_le hp B (a+z) hb

/-- The averaging identity needed by the table prices. The weights on the
two sides are the same finite-source weights, even for coincident signals. -/
theorem posterior_reweight {p s : ι → ℝ} (hp : ∀ i, 0 < p i) :
    (∑ i, p i*∫ z, (post p s (s i+z)-s i)^2 ∂gaussianReal 0 1) =
      ∑ i, p i*∫ z, deriv (post p s) (s i+z) ∂gaussianReal 0 1 := by
  classical
  let B := ∑ i, |s i|
  have hb i : |s i| ≤ B := single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ i)
  have hc : Continuous (post p s) := (post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))
  have shift (f : ι → ℝ → ℝ) (hm : ∀ i, Measurable (f i))
      (hf : ∀ i, Integrable (f i) (gaussianReal (s i) 1)) :
      (∑ i, p i*∫ z, f i (s i+z) ∂gaussianReal 0 1) =
        ∫ y, ∑ i, p i*gaussianPDFReal (s i) 1 y*f i y := by
    have I i : Integrable (fun y ↦ p i*gaussianPDFReal (s i) 1 y*f i y) := by
      simpa only [mul_assoc] using (((normal_integrable _).mp (hf i)).const_mul (p i))
    rw [integral_finset_sum _ (fun i _ ↦ I i)]
    apply sum_congr rfl
    intro i _
    simp_rw [add_comm (s i),mul_assoc,integral_const_mul]
    rw [← integral_map (by fun_prop : AEMeasurable (fun z : ℝ ↦ z+s i) (gaussianReal 0 1))
      (hm i).aestronglyMeasurable,gaussianReal_map_add_const,zero_add]
    exact congrArg (p i * ·) (integral_gaussianReal_eq_integral_smul (by norm_num : (1:ℝ≥0) ≠ 0))
  let f := fun i y ↦ (post p s y-s i)^2
  have mf i : Measurable (f i) := (hc.measurable.sub_const _).pow_const _
  have fi i : Integrable (f i) (gaussianReal (s i) 1) := by
    apply (integrable_const ((B+|s i|)^2)).mono' (mf i).aestronglyMeasurable
    apply Filter.Eventually.of_forall
    intro y
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    have hd := (abs_sub (post p s y) (s i)).trans (add_le_add_right (post_hull hp B hb _) _)
    exact sq_le_sq' (abs_le.mp hd).1 (abs_le.mp hd).2
  have di i : Integrable (deriv (post p s)) (gaussianReal (s i) 1) :=
    (integrable_const (B^2)).mono' (measurable_deriv _).aestronglyMeasurable
      (Filter.Eventually.of_forall fun z ↦ post_variance_le hp B z hb)
  rw [shift f mf fi,shift (fun _ ↦ deriv (post p s)) (fun _ ↦ measurable_deriv _) di]
  exact integral_congr_ae (Filter.Eventually.of_forall fun y ↦ posterior_balance_point hp y)

end Witsenhausen
