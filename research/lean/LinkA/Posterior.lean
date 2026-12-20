import LinkA.Analytic
import LinkA.Transfer
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

open Finset MeasureTheory ProbabilityTheory
open scoped BigOperators
namespace Witsenhausen

variable {ι : Type*} [Fintype ι] [Nonempty ι]

noncomputable def den (p s : ι → ℝ) (y : ℝ) := ∑ i, atom (p i) (s i) y
noncomputable def post (p s : ι → ℝ) (y : ℝ) :=
  (∑ i, s i*atom (p i) (s i) y)/den p s y

theorem den_pos {p : ι → ℝ} (hp : ∀ i, 0 < p i) (s : ι → ℝ) (y : ℝ) :
    0 < den p s y :=
  Finset.sum_pos (fun i _ ↦ mul_pos (hp i) (Real.exp_pos _)) Finset.univ_nonempty

theorem post_cont {p : ι → ℝ} (hp : ∀ i, 0 < p i) :
    Continuous (fun q : (ι → ℝ) × ℝ ↦ post p q.1 q.2) := by
  unfold post den atom
  apply Continuous.div
  · fun_prop
  · fun_prop
  · exact fun q ↦ (den_pos hp q.1 q.2).ne'

theorem post_hull {p s : ι → ℝ} (hp : ∀ i, 0 < p i)
    (B : ℝ) (hB : ∀ i, |s i| ≤ B) (y : ℝ) : |post p s y| ≤ B := by
  rw [post,abs_div,abs_of_pos (den_pos hp _ _),div_le_iff₀ (den_pos hp _ _)]
  unfold den
  rw [mul_sum]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro i _
  have hw : 0 < atom (p i) (s i) y := mul_pos (hp i) (Real.exp_pos _)
  rw [abs_mul,abs_of_pos hw]
  exact mul_le_mul_of_nonneg_right (hB i) hw.le

theorem post_normal {p s : ι → ℝ} (hp : ∀ i, 0 < p i) (y : ℝ) :
    post p s y*den p s y = ∑ i, s i*atom (p i) (s i) y :=
  div_mul_cancel₀ _ (den_pos hp _ _).ne'

/-- Pointwise Bayes Pythagorean identity with unnormalized posterior weights. -/
theorem bayes_square {p s : ι → ℝ} (hp : ∀ i, 0 < p i) (y a : ℝ) :
    ∑ i, atom (p i) (s i) y*(a-s i)^2 =
    (∑ i, atom (p i) (s i) y*(post p s y-s i)^2) + den p s y*(a-post p s y)^2 := by
  let u := post p s y
  let w := fun i ↦ atom (p i) (s i) y
  have moment : ∑ i, (u*w i-s i*w i) = 0 := by
    rw [sum_sub_distrib, ← mul_sum]
    exact sub_eq_zero.mpr (post_normal hp y)
  change ∑ i, w i*(a-s i)^2 = (∑ i, w i*(u-s i)^2)+(∑ i, w i)*(a-u)^2
  have E i : w i*(a-s i)^2 = w i*(u-s i)^2+w i*(a-u)^2+2*(a-u)*(u*w i-s i*w i) := by ring
  simp_rw [E, sum_add_distrib, ← sum_mul, ← mul_sum, moment, mul_zero,add_zero]

noncomputable def posteriorCost (p x s : ι → ℝ) :=
  ∑ i, p i*((s i-x i)^2/25+∫ z, (post p s (s i+z)-s i)^2 ∂gaussianReal 0 1)

theorem posteriorCost_cont_box {p : ι → ℝ} (hp : ∀ i, 0 < p i) (x : ι → ℝ) (B : ℝ) :
    ContinuousOn (posteriorCost p x) (Set.Icc (fun _ ↦ -B) (fun _ ↦ B)) := by
  unfold posteriorCost
  apply continuousOn_finset_sum
  intro i _
  apply continuousOn_const.mul
  apply ContinuousOn.add
  · apply Continuous.continuousOn
    fun_prop
  · apply continuousOn_of_dominated (bound := fun _ ↦ (2*B)^2)
    · intro s _
      apply Continuous.aestronglyMeasurable
      have h : Continuous (fun z ↦ post p s (s i+z)) :=
        (post_cont hp).comp (continuous_const.prodMk (continuous_const.add continuous_id))
      fun_prop
    · intro s hs
      apply Filter.Eventually.of_forall
      intro z
      have hb (j) : |s j| ≤ B := abs_le.mpr ⟨hs.1 j, hs.2 j⟩
      have hp' := post_hull hp B hb (s i+z)
      rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
      have hdiff := (abs_sub _ _).trans (add_le_add hp' (hb i))
      nlinarith [sq_le_sq' (abs_le.mp hdiff).1 (abs_le.mp hdiff).2]
    · exact integrable_const _
    · apply Filter.Eventually.of_forall
      intro z
      have h : Continuous (fun s : ι → ℝ ↦ post p s (s i+z)) :=
        (post_cont hp).comp (continuous_id.prodMk ((continuous_apply i).add continuous_const))
      exact ((h.sub (continuous_apply i)).pow 2).continuousOn

/-- A compact search box is derived from movement alone, using the zero encoder
as a witness. This minimizes over every real signal vector. -/
theorem posterior_minimizer {p : ι → ℝ} (hp : ∀ i, 0 < p i) (x : ι → ℝ) :
    ∃ s : ι → ℝ, ∀ v : ι → ℝ, posteriorCost p x s ≤ posteriorCost p x v := by
  classical
  let J := posteriorCost p x
  let j₀ := J 0
  let radii := fun i ↦ |x i|+Real.sqrt (25*j₀/p i)
  let B := ∑ i, radii i
  have hr i : 0 ≤ radii i := add_nonneg (abs_nonneg _) (Real.sqrt_nonneg _)
  have hB : 0 ≤ B := sum_nonneg fun i _ ↦ hr i
  let box := Set.Icc (fun _ : ι ↦ -B) (fun _ ↦ B)
  have zeroIn : (0 : ι → ℝ) ∈ box :=
    ⟨fun _ ↦ by simpa using neg_nonpos.mpr hB,fun _ ↦ hB⟩
  obtain ⟨s,hs,hm⟩ := isCompact_Icc.exists_isMinOn ⟨_,zeroIn⟩ (posteriorCost_cont_box hp x B)
  refine ⟨s,?_⟩
  intro v
  by_cases low : J v ≤ j₀
  · apply hm
    have inside (i) : |v i| ≤ B := by
      have terms (j) : 0 ≤ p j*((v j-x j)^2/25+
          ∫ z, (post p v (v j+z)-v j)^2 ∂gaussianReal 0 1) :=
        mul_nonneg (hp j).le (add_nonneg (by positivity) (integral_nonneg fun _ ↦ sq_nonneg _))
      have single := Finset.single_le_sum (f := fun j ↦ p j*((v j-x j)^2/25+
          ∫ z, (post p v (v j+z)-v j)^2 ∂gaussianReal 0 1))
        (fun j _ ↦ terms j) (Finset.mem_univ i)
      have hJ : p i*((v i-x i)^2/25) ≤ j₀ := by
        apply le_trans _ (single.trans low)
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (integral_nonneg fun _ ↦ sq_nonneg _)) (hp i).le
      have hsq : (v i-x i)^2 ≤ 25*j₀/p i := (le_div_iff₀ (hp i)).mpr (by linarith)
      have hd : |v i-x i| ≤ Real.sqrt (25*j₀/p i) := by
        simpa only [Real.sqrt_sq_eq_abs] using Real.sqrt_le_sqrt hsq
      have lift := abs_add_le (v i-x i) (x i)
      rw [sub_add_cancel] at lift
      have hr' : radii i ≤ B := single_le_sum (fun k _ ↦ hr k) (mem_univ i)
      dsimp [radii] at hr'
      linarith
    exact ⟨fun i ↦ (abs_le.mp (inside i)).1, fun i ↦ (abs_le.mp (inside i)).2⟩
  · exact (hm zeroIn).trans (le_of_not_ge low)

end Witsenhausen
