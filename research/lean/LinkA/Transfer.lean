import LinkA.Statement
import Mathlib.Tactic

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal NNReal BigOperators
namespace Witsenhausen

noncomputable def lossAt (s g : ℝ → ℝ) (x : ℝ) : ℝ≥0∞ :=
  ∫⁻ z, ENNReal.ofReal ((s x-x)^2/25+(g (s x+z)-s x)^2) ∂gaussianReal 0 1

theorem measurable_lossAt {s g : ℝ → ℝ} (hs : Measurable s) (hg : Measurable g) :
    Measurable (lossAt s g) := by
  let f := fun q : ℝ × ℝ ↦ ENNReal.ofReal
    ((s q.1-q.1)^2/25+(g (s q.1+q.2)-s q.1)^2)
  have hf : Measurable f := by dsimp [f]; fun_prop
  exact hf.lintegral_prod_right' (ν := gaussianReal 0 1)

theorem translate_loss (s g : ℝ → ℝ) (t x : ℝ) :
    lossAt (fun y ↦ s (y+t)-t) (fun y ↦ g (y+t)-t) x = lossAt s g (x+t) := by
  unfold lossAt
  congr 1
  funext z
  dsimp only
  rw [show s (x+t)-t+z+t = s (x+t)+z by ring]
  congr 1
  ring

/-- General Gaussian minorization transfer. 'dom' is the density comparison
to be obtained from the lattice sum; 'finiteBound' is the finite variational
problem. This theorem makes both interfaces explicit. -/
theorem mixture_transfer {ι : Type*} (I : Finset ι) (x : ι → ℝ) (w : ι → ℝ≥0∞)
    (v : ℝ≥0) (hv : v ≠ 0) (b : ℝ≥0∞)
    (dom : ∀ y, ∑ i ∈ I, w i*gaussianPDF (x i) v y ≤ gaussianPDF 0 25 y)
    (finiteBound : ∀ S G : ℝ → ℝ, Measurable S → Measurable G →
      b ≤ ∑ i ∈ I, w i*lossAt S G (x i))
    (s g : ℝ → ℝ) (hs : Measurable s) (hg : Measurable g) :
    b ≤ gaussianCost s g := by
  let L := lossAt s g
  have hL : Measurable L := measurable_lossAt hs hg
  have shift (t : ℝ) : b ≤ ∑ i ∈ I, w i*L (t+x i) := by
    have ht := finiteBound (fun y ↦ s (y+t)-t) (fun y ↦ g (y+t)-t)
      ((hs.comp (measurable_id.add_const t)).sub_const t)
      ((hg.comp (measurable_id.add_const t)).sub_const t)
    simpa only [translate_loss, add_comm t, L] using ht
  have integr (a : ℝ) : (∫⁻ t, L (t+a) ∂gaussianReal 0 v) = ∫⁻ y, gaussianPDF a v y*L y := by
    have hm := gaussianReal_map_add_const (μ := 0) (v := v) a
    rw [zero_add] at hm
    have ha : Measurable (fun t : ℝ ↦ t+a) := measurable_id.add_const a
    rw [← lintegral_map hL ha, hm, gaussianReal_of_var_ne_zero _ hv]
    exact lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _) hL
  calc
    b = ∫⁻ _ : ℝ, b ∂gaussianReal 0 v := by simp
    _ ≤ ∫⁻ t, ∑ i ∈ I, w i*L (t+x i) ∂gaussianReal 0 v := lintegral_mono shift
    _ = ∑ i ∈ I, w i*(∫⁻ t, L (t+x i) ∂gaussianReal 0 v) := by
      have hm (i) : Measurable (fun t : ℝ ↦ L (t+x i)) := hL.comp (measurable_id.add_const _)
      rw [lintegral_finset_sum (f := fun i t ↦ w i*L (t+x i)) I (fun i _ ↦ measurable_const.mul (hm i))]
      simp_rw [lintegral_const_mul _ (hm _)]
    _ = ∫⁻ y, ∑ i ∈ I, w i*(gaussianPDF (x i) v y*L y) := by
      simp_rw [integr]
      rw [lintegral_finset_sum I (fun i _ ↦ measurable_const.mul ((measurable_gaussianPDF _ _).mul hL))]
      simp_rw [lintegral_const_mul _ ((measurable_gaussianPDF _ _).mul hL)]
    _ ≤ ∫⁻ y, gaussianPDF 0 25 y*L y := by
      apply lintegral_mono
      intro y
      simp_rw [← mul_assoc]
      rw [← sum_mul]
      exact mul_le_mul_right' (dom y) _
    _ = gaussianCost s g := by
      change _ = ∫⁻ y, L y ∂gaussianReal 0 25
      rw [gaussianReal_of_var_ne_zero _ (by norm_num : (25:ℝ≥0) ≠ 0)]
      exact (lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _) hL).symm

end Witsenhausen
