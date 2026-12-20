import AnchorPairSupport

/-! Square completion for a fixed trial and two arbitrary step prices.
The signal terms being priced are bin means, with no assumption of
membership in a trial family. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
variable (m : Weights ι) (n : Weights κ)

def fee (x e : ι → ℝ) :=
    ∑ i, m.w i * (0.125 * m.center x i ^ 2 + e i * m.center x i)

def tax (a e : ι → ℝ) (A : Cloud) :=
    let G := m.slopeAt a A
    ∑ i, m.w i * (0.125 * m.center a i ^ 2 + e i * m.center a i +
        2*(m.center G i - 0.25*m.center a i - e i)^2)

def line (a e : ι → ℝ) (b f : κ → ℝ) (d : ℝ) :=
    let A := (m.cloud a).merge (n.cloud b)
    m.charge n a b - m.tax a e A - n.tax b f A + m.impulse a A*(n.mean b-m.mean a-d)

omit [Nonempty ι] in
theorem mean_sub (x a : ι → ℝ) : m.mean (x-a) = m.mean x - m.mean a := by
    simp only [mean,Pi.sub_apply,mul_sub,Finset.sum_sub_distrib,sub_div]

omit [Nonempty ι] in
theorem center_sub (x a : ι → ℝ) : m.center (x-a) = m.center x - m.center a := by
    ext i
    simp only [center,mean_sub,Pi.sub_apply]
    ring

theorem center_zero (x : ι → ℝ) : (∑ i, m.w i*m.center x i) = 0 := by
    simp only [center,mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul]
    rw [← m.mass_mean x,total,sub_self]

theorem linear_center (a v : ι → ℝ) (A : Cloud) :
        m.linear a v A = m.impulse a A * m.mean v +
        ∑ i, m.w i * (m.center (m.slopeAt a A) i * m.center v i) := by
    let G := m.slopeAt a A
    have q : (∑ i, m.w i * (m.center G i * m.center v i)) =
            ∑ i, m.w i * G i * m.center v i := by
        have e (i : ι) : m.w i * (m.center G i * m.center v i) =
                m.w i*G i*m.center v i - m.mean G * (m.w i * m.center v i) := by
            unfold center
            ring
        simp_rw [e]
        rw [Finset.sum_sub_distrib,← Finset.mul_sum,m.center_zero,mul_zero,sub_zero]
    rw [q,impulse,Finset.sum_mul,← Finset.sum_add_distrib,linear]
    apply Finset.sum_congr rfl
    intro i _
    unfold G center
    ring

theorem square_cell (h u e g : ℝ) :
        0.125*u^2 + e*u - (0.125*h^2 + e*h + 2*(g-0.25*h-e)^2) ≤
            g*(u-h) + 0.25*(u-h)^2 := by
    linarith only [sq_nonneg ((u-h)+4*(g-0.25*h-e))]

theorem linear_floor (a x e : ι → ℝ) (A : Cloud) :
        m.impulse a A*(m.mean x-m.mean a) + m.fee x e - m.tax a e A ≤
            m.linear a (x-a) A + 0.25*m.scatter (x-a) := by
    rw [linear_center,mean_sub,add_sub_assoc,add_assoc]
    apply add_le_add le_rfl
    simp only [fee,tax,scatter,center_sub,Pi.sub_apply,← Finset.sum_sub_distrib,
        Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_sub,mul_left_comm (0.25:ℝ),← mul_add]
    exact mul_le_mul_of_nonneg_left (square_cell _ _ _ _) (m.pos i).le

variable {m n} {x a : ι → ℝ} {y b : κ → ℝ}

theorem Pair.trial_line (j : m.Pair n a b) (k : m.Pair n x y)
        (c : KernelCells) (e : ι → ℝ) (f : κ → ℝ) :
        m.line n a e b f (n.mean y-m.mean x) + m.fee x e + n.fee y f ≤ m.charge n x y := by
    have z := j.support k c
    rw [pairGrad_eq] at z
    let A := (m.cloud a).merge (n.cloud b)
    have p : n.impulse b A = -m.impulse a A := eq_neg_of_add_eq_zero_left
        (by rw [add_comm];exact m.impulse_cancel n a b)
    have q := n.linear_floor b y f A
    rw [p] at q
    have t := m.linear_floor a x e A
    unfold A at q t
    unfold line
    dsimp only
    linarith only [q,z,t]

end Weights

end

end Witsenhausen.Anchor
