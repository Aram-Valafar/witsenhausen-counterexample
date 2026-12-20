import LinkA.Posterior
open Finset Real
namespace Witsenhausen

/-- Finite Gibbs inequality in the direction used by the tail bound. -/
theorem posterior_entropy {ι : Type*} (I : Finset ι) (p q : ι → ℝ)
    (hp : ∀ i ∈ I, 0 < p i) (hq : ∀ i ∈ I, 0 < q i)
    (P : ∑ i ∈ I, p i = 1) (Q : ∑ i ∈ I, q i = 1) :
    (∑ i ∈ I, q i*Real.log (p i/q i)) ≤ 0 := by
  calc
    _ ≤ ∑ i ∈ I, (p i-q i) := by
      apply sum_le_sum
      intro i hi
      have h := mul_le_mul_of_nonneg_left
        (Real.log_le_sub_one_of_pos (div_pos (hp _ hi) (hq _ hi))) (hq _ hi).le
      calc
        _ ≤ _ := h
        _ = _ := by field_simp [(hq _ hi).ne']
    _ = 0 := by rw [sum_sub_distrib,P,Q,sub_self]

/-- A bound on the posterior mean using just one nearby source atom. -/
theorem source_tail {ι : Type*} [Fintype ι] [Nonempty ι] {p s : ι → ℝ}
    (hp : ∀ i, 0 < p i) (P : ∑ i, p i = 1) (c z radius : ℝ)
    (j : ι) (near : |s j-c| ≤ radius) :
    |post p s (c+z)-c| ≤ |z|+
      Real.sqrt ((|z|+radius)^2+2*Real.log (1/p j)) := by
  let y := c+z
  let D := den p s y
  let w := fun i ↦ atom (p i) (s i) y
  let q := fun i ↦ w i / D
  have hD : 0 < D := den_pos hp s y
  have hw i : 0 < w i := mul_pos (hp i) (exp_pos _)
  have hq i : 0 < q i := div_pos (hw i) hD
  have Q : ∑ i, q i = 1 := by
    dsimp [q]
    rw [← sum_div]
    exact div_self hD.ne'
  have mean : ∑ i, q i*s i = post p s y := by
    unfold post
    rw [sum_div]
    apply sum_congr rfl
    intro i _
    dsimp [q,w,D]
    ring
  let A := post p s y
  have jensen : (A-y)^2 ≤ ∑ i, q i*(s i-y)^2 := by
    have eq (i) : q i*(s i-y)^2 = q i*(s i-A)^2 +
        (2*(A-y)*(q i*s i) + (y^2-A^2)*q i) := by ring
    simp_rw [eq,sum_add_distrib,← mul_sum,Q,mean]
    have hh : 0 ≤ ∑ i, q i*(s i-A)^2 := sum_nonneg fun i _ ↦ mul_nonneg (hq i).le (sq_nonneg _)
    change (A-y)^2 ≤ _+(2*(A-y)*A+(y^2-A^2)*1)
    linarith
  have ent := posterior_entropy univ p q (fun i _ ↦ hp i) (fun i _ ↦ hq i) P Q
  have logeq (i) : Real.log (p i/q i) = Real.log D + ((s i-y)^2-y^2)/2 := by
    rw [Real.log_div (hp i).ne' (hq i).ne']
    dsimp only [q]
    rw [Real.log_div (hw i).ne' hD.ne']
    dsimp only [w,atom]
    rw [Real.log_mul (hp i).ne' (exp_pos _).ne',Real.log_exp]
    ring
  simp_rw [logeq] at ent
  have gather (i) : q i*(Real.log D+((s i-y)^2-y^2)/2) =
      (Real.log D-y^2/2)*q i+(q i*(s i-y)^2)/2 := by ring
  simp_rw [gather,sum_add_distrib,← mul_sum,← sum_div,Q] at ent
  have one : w j ≤ D := single_le_sum (fun i _ ↦ (hw i).le) (mem_univ j)
  have low := Real.log_le_log (hw j) one
  change Real.log (p j*exp (s j*y-(s j)^2/2)) ≤ _ at low
  rw [Real.log_mul (hp _).ne' (exp_pos _).ne',Real.log_exp] at low
  have hj : |s j-y| ≤ |z|+radius := by
    rw [show s j-y = (s j-c)-z by dsimp [y]; ring,add_comm]
    exact (abs_sub _ _).trans (add_le_add_right near _)
  have hj2 := sq_le_sq' (abs_le.mp hj).1 (abs_le.mp hj).2
  have hs : (A-y)^2 ≤ (|z|+radius)^2+2*Real.log (1/p j) := by
    rw [one_div,Real.log_inv]
    linarith
  have hd := Real.sqrt_le_sqrt hs
  rw [Real.sqrt_sq_eq_abs] at hd
  have tr := abs_add_le (A-y) z
  rw [show A-y+z = A-c by dsimp [y]; ring] at tr
  linarith

end Witsenhausen
