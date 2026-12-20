import LinkA.Reduction
import LinkA.Cover
import LinkA.Tilts

open Finset MeasureTheory ProbabilityTheory Set Metric
open scoped BigOperators
namespace Witsenhausen

/-- The physical posterior and its bounded support supply compactness of the
risk sublevel; a finite cover or an ordered assignment is never an oracle input. -/
theorem compact_low_risk {ι : Type*} [Fintype ι] [Nonempty ι] {p : ι → ℝ}
    (hp : ∀ i, 0 < p i) (s : ι → ℝ) :
    IsCompact {a : ℝ | risk (post p s) a ≤ 9/10} := by
  let g := post p s
  let B := ∑ i, |s i|
  have hB : 0 ≤ B := sum_nonneg fun _ _ ↦ abs_nonneg _
  have b i : |s i| ≤ B := single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ i)
  have bound y : |g y| ≤ B := post_hull hp B b y
  have hg : Continuous g := (post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))
  let box := Set.Icc (-(B+1)) (B+1)
  have inside (a : ℝ) (ha : risk g a ≤ 9/10) : a ∈ box := by
    by_contra h
    have hlarge : B+1 < |a| := by
      by_contra! h'
      exact h (abs_le.mp h')
    have lo (z) : (1:ℝ) ≤ (g (a+z)-a)^2 := by
      have tri := abs_sub (g (a+z)) (g (a+z)-a)
      rw [sub_sub_cancel] at tri
      have v : 1 ≤ |g (a+z)-a| := by linarith [bound (a+z)]
      nlinarith [sq_abs (g (a+z)-a),mul_nonneg (sub_nonneg.mpr v) (show 0 ≤ |g (a+z)-a|+1 by positivity)]
    have H := integral_mono (μ := gaussianReal 0 1) (integrable_const 1)
      (posteriorRisk_integrable hp s a) lo
    change (∫ _ : ℝ, (1:ℝ) ∂gaussianReal 0 1) ≤ risk g a at H
    simp at H
    linarith
  have cont : ContinuousOn (risk g) box := by
    apply continuousOn_of_dominated (bound := fun _ ↦ (2*B+1)^2)
    · intro a _
      apply Continuous.aestronglyMeasurable
      fun_prop
    · intro a ha
      apply Filter.Eventually.of_forall
      intro z
      have t := (abs_sub (g (a+z)) a).trans (add_le_add (bound _) (abs_le.mpr ha : |a| ≤ B+1))
      rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
      nlinarith [sq_le_sq' (abs_le.mp t).1 (abs_le.mp t).2]
    · exact integrable_const _
    · apply Filter.Eventually.of_forall
      intro z
      apply Continuous.continuousOn
      fun_prop
  have eq : {a : ℝ | risk g a ≤ 9/10} = box ∩ (risk g) ⁻¹' Iic (9/10) := by
    ext x
    exact ⟨fun h ↦ ⟨inside _ h,h⟩,And.right⟩
  rw [show post p s = g from rfl,eq]
  exact isCompact_Icc.of_isClosed_subset
    (cont.preimage_isClosed_of_isClosed (by exact isClosed_Icc) isClosed_Iic)
    Set.inter_subset_left

theorem continuous_posterior_risk {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i) :
    Continuous (risk (post p s)) := by
  let r := risk (post p s)
  have hpost : Continuous (post p s) := (post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))
  show Continuous r
  apply continuous_iff_continuousAt.mpr
  intro a
  let B := ∑ i, |s i|
  have bound i : |s i| ≤ B := single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ i)
  let e := fun z ↦ post p s (a+z)-a
  have be z : |e z| ≤ B+|a| := (abs_sub _ _).trans
    (add_le_add_right (post_hull hp B bound _) _)
  have me : Measurable e := (hpost.measurable.comp (measurable_const.add measurable_id)).sub_const a
  have be2 z : |(e z)^2| ≤ (B+|a|)^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (be z)).1 (abs_le.mp (be z)).2
  have hA : Continuous (moment (fun z ↦ (e z)^2) 0) := continuous_iff_continuousAt.mpr
    fun t ↦ (signed_moment_deriv (me.pow_const _) _ be2 0 t).continuousAt
  have hC : Continuous (moment e 0) := continuous_iff_continuousAt.mpr
    fun t ↦ (signed_moment_deriv me _ be 0 t).continuousAt
  have eq : r = fun x ↦ Real.exp (-(x-a)^2/2)*
      (moment (fun z ↦ (e z)^2) 0 (x-a)-2*(x-a)*moment e 0 (x-a))+(x-a)^2 := by
    funext x
    simpa [r] using risk_shift hpost.measurable a (x-a) _ be
  rw [eq]
  fun_prop


end Witsenhausen
