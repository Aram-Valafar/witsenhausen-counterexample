import LinkA.Bayes
import LinkA.Lattice
import LinkA.Connector

open Finset MeasureTheory ProbabilityTheory
open scoped BigOperators ENNReal NNReal

namespace Witsenhausen

def sourceIndices : Finset ℤ := Icc (-156) 156
abbrev SourceIndex := ↥sourceIndices

instance : Nonempty SourceIndex := ⟨⟨0, by decide⟩⟩

noncomputable def gridPoint (i : SourceIndex) : ℝ := (i.val:ℝ)/8

/-- This predicate uses the physical Gaussian observation law. It contains
neither path data nor numerical cell hypotheses. -/
def IsFiniteOptimum (p : SourceIndex → ℝ) (s : SourceIndex → ℝ) : Prop :=
  ∀ v : SourceIndex → ℝ, ∀ g : ℝ → ℝ, Measurable g →
    ENNReal.ofReal (posteriorCost p gridPoint s) ≤
      ∑ i, ENNReal.ofReal (p i)*(ENNReal.ofReal ((v i-gridPoint i)^2/25)+decoderLoss (v i) g)

/-- A finite optimum is a best response at *each atom* for the same receiver.
When varying one atom the decoder stays fixed. -/
theorem atom_best_response {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (opt : IsFiniteOptimum p s) (i : SourceIndex) (a : ℝ) :
    let r := fun u ↦ ∫ z, (post p s (u+z)-u)^2 ∂gaussianReal 0 1
    (s i-gridPoint i)^2/25+r (s i) ≤ (a-gridPoint i)^2/25+r a := by
  classical
  let r := fun u ↦ ∫ z, (post p s (u+z)-u)^2 ∂gaussianReal 0 1
  let cost := fun j u ↦ (u-gridPoint j)^2/25+r u
  let alt := Function.update s i a
  have hg : Measurable (post p s) := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have dec (u) : decoderLoss u (post p s) = ENNReal.ofReal (r u) := by
    rw [decoderLoss_shift hg]
    exact (ofReal_integral_eq_lintegral_ofReal (posteriorRisk_integrable hp s u)
      (Filter.Eventually.of_forall (fun _ ↦ sq_nonneg _))).symm
  have nonneg (u) : 0 ≤ r u := integral_nonneg (fun _ ↦ sq_nonneg _)
  have mov (u j) : 0 ≤ (u-gridPoint j)^2/25 := by positivity
  have cn j u : 0 ≤ p j*cost j u := mul_nonneg (hp j).le (add_nonneg (mov _ _) (nonneg _))
  have H := opt alt (post p s) hg
  simp_rw [dec,← ENNReal.ofReal_add (mov _ _) (nonneg _),← ENNReal.ofReal_mul (hp _).le] at H
  change ENNReal.ofReal (∑ j, p j*cost j (s j)) ≤ ∑ j, ENNReal.ofReal (p j*cost j (alt j)) at H
  rw [← ENNReal.ofReal_sum_of_nonneg (fun j _ ↦ cn j _),ENNReal.ofReal_le_ofReal_iff
    (Finset.sum_nonneg fun j _ ↦ cn j _)] at H
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),← Finset.add_sum_erase _ _ (Finset.mem_univ i)] at H
  have rest : ∑ j ∈ Finset.univ.erase i, p j*cost j (alt j) =
      ∑ j ∈ Finset.univ.erase i, p j*cost j (s j) := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [show alt j = s j from Function.update_of_ne (Finset.mem_erase.mp hj).1 _ _]
  rw [rest, show alt i = a from Function.update_self ..] at H
  exact (mul_le_mul_iff_right₀ (hp i)).mp (le_of_add_le_add_right H)

theorem optimum_ordered {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (opt : IsFiniteOptimum p s) {i j : SourceIndex} (h : gridPoint i < gridPoint j) :
    s i ≤ s j := best_response_order h (atom_best_response hp opt i (s j))
      (atom_best_response hp opt j (s i))

/-- The only external numerical inputs to the *source transfer* are bounds
on the 313 individual weights and one scalar cap. The independent, remaining
finite-policy lower-bound obligation is explicit as 'optimum'. -/
theorem reduce_to_finite_optimum {w : ℤ → ℝ} {D : ℝ} (G₀ G₁ : ℕ)
    (pos : ∀ i ∈ sourceIndices, 0 < w i) (hD : 0 ≤ D)
    (mass : ∀ j ∈ sourceIndices, w j ≤ D*(1/8)*gaussianPDFReal 0 (2499/100) (j/8))
    (cap : let q := Real.exp (-Real.pi*(2*Real.pi*(2499/250000)/(1/8)^2))
           D*(1+2*q/(1-q^3)) ≤ 1)
    (optimum : ∀ s, IsFiniteOptimum (fun i ↦ w i.val) s →
      (((transferred G₀+transferred G₁)/2 : ℚ) : ℝ) ≤ posteriorCost (fun i ↦ w i.val) gridPoint s) :
    GaussianConnectorConclusion G₀ G₁ := by
  classical
  let W := fun i : SourceIndex ↦ w i.val
  have hp (i) : 0 < W i := pos _ i.property
  obtain ⟨s,hs⟩ := finite_optimal hp gridPoint
  have hlo := optimum s hs
  intro S G hS hG
  apply mixture_transfer univ gridPoint (fun i ↦ ENNReal.ofReal (W i)) (1/100) (by norm_num) _ _ _ S G hS hG
  · intro y
    have h := density_bound_from_words sourceIndices w D hD mass cap y
    unfold gaussianPDF
    simp_rw [← ENNReal.ofReal_mul (hp _).le]
    rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ ↦ mul_nonneg (hp i).le (gaussianPDFReal_nonneg _ _ _))]
    apply ENNReal.ofReal_le_ofReal
    change (∑ i ∈ sourceIndices.attach, (fun j : ℤ ↦ w j*
      gaussianPDFReal ((j:ℝ)/8) (1/100) y) i.val) ≤ _
    exact (Finset.sum_attach sourceIndices (fun j : ℤ ↦ w j*
      gaussianPDFReal ((j:ℝ)/8) (1/100) y)).le.trans h
  · intro S' G' hS' hG'
    apply (ENNReal.ofReal_le_ofReal hlo).trans
    apply (hs (fun i ↦ S' (gridPoint i)) G' hG').trans_eq
    apply Finset.sum_congr rfl
    intro i _
    rw [decoderLoss_shift hG']
    congr 1
    unfold lossAt
    have mov : 0 ≤ (S' (gridPoint i)-gridPoint i)^2/25 := by positivity
    simp_rw [ENNReal.ofReal_add mov (sq_nonneg _)]
    rw [lintegral_add_left measurable_const]
    simp

end Witsenhausen
