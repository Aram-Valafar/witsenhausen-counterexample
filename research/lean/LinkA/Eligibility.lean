import LinkA.GaussianConnector
import LinkA.Faces

open MeasureTheory ProbabilityTheory Finset
namespace Witsenhausen

theorem posterior_slope_nonnegative {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i) (y : ℝ) :
    0 ≤ deriv (post p s) y := by
  have E := posterior_balance_point (s := s) hp y
  rw [←sum_mul] at E
  have den : 0 < ∑ i, p i*gaussianPDFReal (s i) 1 y :=
    sum_pos (fun i _ ↦ mul_pos (hp i) (gaussianPDFReal_pos _ _ _ (by norm_num))) univ_nonempty
  have h : 0 ≤ (∑ i, p i*gaussianPDFReal (s i) 1 y)*deriv (post p s) y := by
    rw [←E]
    exact sum_nonneg fun i _ ↦ mul_nonneg (mul_nonneg (hp i).le (gaussianPDFReal_nonneg _ _ _)) (sq_nonneg _)
  exact nonneg_of_mul_nonneg_right h den

theorem gridPoint_abs (i : SourceIndex) : |gridPoint i| ≤ 39/2 := by
  obtain ⟨lo,hi⟩ := mem_Icc.mp i.property
  unfold gridPoint
  apply abs_le.mpr
  have a : (-156:ℝ) ≤ (i.val:ℝ) := by exact_mod_cast lo
  have b : (i.val:ℝ) ≤ 156 := by exact_mod_cast hi
  constructor <;> linarith

theorem active_center_bound {p s} (C : Allocation p s) (i : SourceIndex) (h : C.active i = true) :
    |C.center i| < 27 := by
  have near := (of_decide_eq_true h : risk (post p s) (s i) ≤ 9/10 ∧ _).2
  have tri := abs_sub (gridPoint i) (gridPoint i-C.center i)
  rw [sub_sub_cancel] at tri
  linarith [gridPoint_abs i]

/-- The fallback applies to the physical unrounded cost of every excluded atom.
In particular the derivative reweight is nonnegative on the high-risk branch. -/
theorem discarded_price {p s} (C : Allocation p s) (hp : ∀ i, 0 < p i)
    (l r : ℝ → FaceBin) (i : SourceIndex) (h : C.active i = false) (u v : ℝ) :
    let a := C.atom l r (atomNumber i)
    (160:ℝ)/10^7*56221 ≤ a.move v+(a.r+a.adjust u) := by
  simp only [Allocation.atom,indexOf_number,PhaseAtom.move,PhaseAtom.adjust,h,Bool.false_eq_true,
    if_false,add_zero]
  have D : 0 ≤ ∫ z, deriv (post p s) (s i+z) ∂gaussianReal 0 1 :=
    integral_nonneg (fun _ ↦ posterior_slope_nonnegative hp _)
  by_cases low : risk (post p s) (s i) ≤ 9/10
  · have far : 15/2 ≤ |gridPoint i-C.center i| := by
      by_contra! bad
      have H : C.active i = true := decide_eq_true ⟨low,bad⟩
      simp [h] at H
    have F := fallback_movement (t := s i-C.center i) (rounded := C.center i) far
      (C.selected i low).1.close.le (by norm_num)
    rw [show C.center i+(s i-C.center i) = s i by ring] at F
    have riskPos : 0 ≤ risk (post p s) (s i) := integral_nonneg fun _ ↦ sq_nonneg _
    unfold blended
    linarith
  · unfold blended
    linarith [sq_nonneg (s i-gridPoint i)]

/-- Confirmed physical window in ticks for every retained atom; it stays
strictly inside the released offset array with origin 2049. -/
theorem retained_offset {p s} (C : Allocation p s) (i : SourceIndex) (h : C.active i = true)
    (v : ℝ) (hv : v ∈ Set.Icc (0:ℝ) 1) :
    let y := ⌊256*C.center i+v⌋;
    -7168 ≤ y ∧ y < 7168 ∧ -1920 ≤ y-32*i.val ∧ y-32*i.val ≤ 1920 := by
  have center := abs_lt.mp (active_center_bound C i h)
  have close := (of_decide_eq_true h : risk (post p s) (s i) ≤ 9/10 ∧ _).2
  have near := abs_lt.mp close
  dsimp [gridPoint] at near
  have lo := Int.floor_le (256*C.center i+v)
  have hi := Int.lt_floor_add_one (256*C.center i+v)
  dsimp only
  constructor
  · exact_mod_cast (show (-7168:ℝ) ≤ (⌊256*C.center i+v⌋:ℝ) by linarith [center.1,hv.1])
  constructor
  · exact_mod_cast (show (⌊256*C.center i+v⌋:ℝ) < 7168 by linarith [center.2,hv.2])
  constructor
  · have lt : (-1921:ℤ) < ⌊256*C.center i+v⌋-32*i.val := by
      exact_mod_cast (show (-1921:ℝ) < (⌊256*C.center i+v⌋:ℝ)-32*(i.val:ℝ) by linarith [near.2,hv.1])
    omega
  · have lt : ⌊256*C.center i+v⌋-32*i.val < 1921 := by
      exact_mod_cast (show (⌊256*C.center i+v⌋:ℝ)-32*(i.val:ℝ) < 1921 by linarith [near.1,hv.2])
    omega

end Witsenhausen
