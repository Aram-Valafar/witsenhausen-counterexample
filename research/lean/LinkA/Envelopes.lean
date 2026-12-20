import LinkA.Eligibility
import LinkA.Entropy
import Mathlib.Analysis.Complex.ExponentialBounds

open Finset MeasureTheory ProbabilityTheory
namespace Witsenhausen

/-- The unnormalized minorant and the normalized finite model have the same decoder. -/
theorem post_rescale {ι : Type*} [Fintype ι] (p s : ι → ℝ) {a : ℝ} (ha : 0 < a) (y : ℝ) :
    post (fun i ↦ p i/a) s y = post p s y := by
  have h i : atom (p i/a) (s i) y = atom (p i) (s i) y / a := by unfold atom; ring
  unfold post den
  simp_rw [h,mul_div_assoc',←sum_div]
  exact div_div_div_cancel_right₀ ha.ne' _ _

/-- Two pointwise envelopes used on the tails of the numerical integrals.
The input weight floor concerns normalized probabilities; the cost hypothesis
is on the scale of the unnormalized weights p. -/
theorem retained_envelopes {p s : SourceIndex → ℝ} (C : Allocation p s)
    (hp : ∀ i, 0 < p i) (floorMass : ∀ i, 99/20000000 ≤ p i/(∑ j, p j))
    (cost : posteriorCost p gridPoint s ≤ (17/100)*(∑ j, p j))
    (i : SourceIndex) (active : C.active i = true) (z : ℝ) :
    |post p s (C.center i+z)-C.center i| ≤ min 1030 (2*|z|+6) := by
  let a := ∑ j, p j
  have ha : 0 < a := sum_pos (fun j _ ↦ hp j) univ_nonempty
  let w := fun j ↦ p j/a
  have hw j : 0 < w j := div_pos (hp j) ha
  have P : ∑ j, w j = 1 := by dsimp [w]; rw [←sum_div]; exact div_self ha.ne'
  have signal j : |s j| ≤ 1000 := by
    let r := fun k ↦ risk (post p s) (s k)
    have hr k : 0 ≤ r k := integral_nonneg (fun _ ↦ sq_nonneg _)
    have term k : 0 ≤ p k*((s k-gridPoint k)^2/25+r k) :=
      mul_nonneg (hp _).le (add_nonneg (by positivity) (hr k))
    have part := (single_le_sum (f := fun k ↦ p k*((s k-gridPoint k)^2/25+r k)) (fun k _ ↦ term k)
      (mem_univ j)).trans cost
    have move : p j*((s j-gridPoint j)^2/25) ≤ (17/100)*a :=
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (hr j)) (hp j).le).trans part
    have lower := (le_div_iff₀ ha).mp (floorMass j)
    have sq := (mul_le_mul_of_nonneg_right lower (by positivity : 0 ≤ (s j-gridPoint j)^2/25)).trans move
    have small : (99/20000000)*((s j-gridPoint j)^2/25) ≤ (17/100:ℝ) := by
      apply (mul_le_mul_iff_left₀ ha).mp
      calc
        _ = 99/20000000*a*((s j-gridPoint j)^2/25) := by ring
        _ ≤ _ := sq
    have delta : |s j-gridPoint j| ≤ 980 := by
      apply abs_le.mpr
      exact abs_le_of_sq_le_sq' (by nlinarith only [small]) (by norm_num)
    have tri := abs_add_le (s j-gridPoint j) (gridPoint j)
    rw [sub_add_cancel] at tri
    linarith [gridPoint_abs j]
  have center := active_center_bound C i active
  refine le_min ?_ ?_
  · exact ((abs_sub _ _).trans (add_le_add (post_hull hp _ signal _) center.le)).trans (by norm_num)
  have near := (C.selected i (of_decide_eq_true active :
    risk (post p s) (s i) ≤ 9/10 ∧ _).1).1.close
  have loc := source_tail (s := s) hw P (C.center i) z (5/2) i near.le
  rw [show post w s (C.center i+z) = post p s (C.center i+z) from post_rescale p s ha _] at loc
  have E : (20000000/99:ℝ) ≤ Real.exp 14 := by
    have b : (5/2:ℝ) ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
    have q := pow_le_pow_left₀ (by norm_num) b 14
    rw [←Real.exp_nat_mul] at q
    norm_num at q ⊢
    linarith
  have inv : 1 / w i ≤ (20000000/99:ℝ) := by
    apply (div_le_iff₀ (hw i)).mpr
    nlinarith only [show 99/20000000 ≤ w i from floorMass i]
  have log := Real.log_le_log (div_pos one_pos (hw i)) (inv.trans E)
  rw [Real.log_exp] at log
  have rt : Real.sqrt ((|z|+5/2)^2+2*Real.log (1/w i)) ≤ |z|+6 := by
    apply (Real.sqrt_le_iff).mpr
    exact ⟨by linarith [abs_nonneg z],by nlinarith [abs_nonneg z]⟩
  linarith

end Witsenhausen
