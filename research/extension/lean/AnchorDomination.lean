import AnchorRate

/-! Uniform bounds on a neighborhood of a finite displacement, for
passing derivatives through the full Gaussian integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι : Type} [Fintype ι] [Nonempty ι]
variable {x a v : ι → ℝ} {R : ℝ}

structure Box (x v : ι → ℝ) (R : ℝ) : Prop where
    pos : 0 < R
    action : ∀ i, |x i| ≤ R
    speed : ∀ i, |v i| ≤ R

theorem neighborhood (a v : ι → ℝ) (t : ℝ) :
        ∃ R : ℝ, ∀ u ∈ Metric.ball t 1, Box (move a v u) v R := by
    obtain ⟨c,p,h⟩ := bounded a
    obtain ⟨b,q,k⟩ := bounded v
    refine ⟨c+(|t|+1)*b,fun u hu => ⟨by positivity,?_,?_⟩⟩
    · intro i
      rw [Metric.mem_ball,Real.dist_eq] at hu
      have s : |u| ≤ |t|+1 := by linarith only [hu,abs_sub_abs_le_abs_sub u t]
      refine (abs_add_le _ _).trans (add_le_add (h i) ?_)
      rw [abs_mul]
      exact mul_le_mul s (k i) (abs_nonneg _) (by positivity)
    · intro i
      exact (k i).trans (by nlinarith only [p,mul_nonneg (abs_nonneg t) q.le])

def speedCap (R y : ℝ) := (2*R)*(1+2*R*(|y|+2*R))

theorem speed_mod (R : ℝ) : Moderate (speedCap R) :=
    (moderate_const _).mul ((moderate_const _).add
        ((moderate_const _).mul (moderate_id.abs.add (moderate_const _))))

namespace Box

variable (h : Box x v R) (m : Weights ι)
include h

theorem bound (y : ℝ) : |(m.cloud x).predict y| ≤ R :=
    abs_le.mpr ((m.within fun i => abs_le.mp (h.action i)).predict y)

theorem error (y : ℝ) (i : ι) : |(m.cloud x).predict y-x i| ≤ 2*R :=
    (abs_sub _ _).trans (by linarith only [h.bound m y,h.action i])

theorem rate_cap (z : ℝ) (i : ι) :
        |m.rate x (fun j => v j-v i) (x i+z)| ≤ speedCap R z := by
    let y := x i+z
    let c := (m.cloud x).weight y
    have p : 0 < c := (m.cloud x).weight_pos _
    have r := h.pos
    have d : |y| ≤ |z|+R := (abs_add_le _ _).trans (by linarith only [h.action i])
    unfold rate Cloud.invW
    rw [abs_mul,abs_inv,abs_of_pos p,← div_eq_mul_inv,div_le_iff₀ p]
    unfold c
    rw [weight,Finset.mul_sum]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    refine Finset.sum_le_sum (fun j _ => ?_)
    change |m.w j * (v j-v i)*(m.cloud x).score (x j) y| ≤
        speedCap R z * (m.w j * tilt (x j) y)
    rw [Cloud.score,abs_mul,abs_mul,abs_mul,abs_of_pos (m.pos j),abs_of_pos (tilt_pos _ _)]
    have t : |v j-v i| ≤ 2*R := (abs_sub _ _).trans (by
        linarith only [h.speed j,h.speed i])
    have u : |1+(x j-(m.cloud x).predict y)*(y-x j)| ≤ 1+2*R*(|z|+2*R) := by
        refine (abs_add_le _ _).trans ?_
        rw [abs_one,abs_mul,abs_sub_comm (x j)]
        apply add_le_add le_rfl
        exact mul_le_mul (h.error m _ _) ((abs_sub _ _).trans
            (by linarith only [d,h.action j])) (abs_nonneg _) (by positivity)
    rw [mul_comm (m.w j) |v j-v i|,mul_mul_mul_comm,speedCap]
    exact mul_le_mul_of_nonneg_right (mul_le_mul t u (abs_nonneg _) (by positivity))
        (mul_pos (m.pos _) (tilt_pos _ _)).le

end Box

end Weights

end

end Witsenhausen.Anchor
