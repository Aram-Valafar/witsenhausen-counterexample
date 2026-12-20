import AnchorEnvelope

/-! The symmetric second variation and the mixed-population expansion.
Off-diagonal interactions are counted in both orders. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
variable (m : Weights ι) (n : Weights κ)

def block (x v : ι → ℝ) (y w : κ → ℝ) (A : Cloud) :=
    ∑ i, ∑ j, m.w i*n.w j*(v i-w j)^2*A.kernel (x i) (y j)

def hess (x v : ι → ℝ) := m.block m x v x v (m.cloud x)

theorem gradient_deriv (a v : ι → ℝ) (t : ℝ) :
        HasDerivAt (fun u => m.gradient (move a v u) v) (m.hess (move a v t) v) t := by
    apply (HasDerivAt.fun_sum (u := Finset.univ) (fun i _ =>
        (m.velocity_rate a v i t).const_mul (m.w i*v i))).congr_deriv
    let x := move a v t
    let A := m.cloud x
    let z (i j : ι) := m.w i*v i * (2*m.w j*(v i-v j)*A.kernel (x i) (x j))
    have e : (∑ i, m.w i*v i*m.row x v i) = ∑ i, ∑ j, z i j := by
        simp only [z,A,row,Finset.mul_sum]
    rw [e]
    change _ = m.block m x v x v A
    have f : (∑ i, ∑ j, z i j) + (∑ i, ∑ j, z i j) = 2*m.block m x v x v A := by
        conv_lhs => rhs; rw [Finset.sum_comm]
        unfold block
        rw [← Finset.sum_add_distrib,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        rw [← Finset.sum_add_distrib,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        unfold z
        rw [A.kernel_comm (x j)]
        ring
    linarith only [f]

theorem translate (x : ι → ℝ) :
        (∑ i, m.w i * velocity (m.cloud x).predict (x i)) = 0 := by
    have e : (fun u => (m.cloud (move x (fun _ => 1) u)).D) = fun _ => (m.cloud x).D := by
        ext u
        obtain ⟨l,r,h⟩ := m.contained x
        have j : move x (fun _ => 1) u = fun i => x i - -u := by ext i; simp [move]
        rw [j,← rebase,h.D_rebase]
    have t := m.D_deriv x (fun _ => 1) 0
    rw [e,show move x (fun _ => 1) 0 = x by ext i; simp [move]] at t
    simpa only [gradient,mul_one] using t.unique (hasDerivAt_const (0:ℝ) _)

omit [Nonempty ι] [Nonempty κ] in
theorem block_comm (x v : ι → ℝ) (y w : κ → ℝ) (A : Cloud) :
        m.block n x v y w A = n.block m y w x v A := by
    unfold block
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro i _
    rw [A.kernel_comm,mul_comm (m.w i),sub_sq_comm]

theorem pair_expansion (x v : ι → ℝ) (y w : κ → ℝ) :
        let A := (m.cloud x).merge (n.cloud y)
        (m.join n).hess (Sum.elim x y) (Sum.elim v w) =
            m.block m x v x v A + n.block n y w y w A + 2*m.block n x v y w A := by
    intro A
    rw [hess,merge]
    have e : (m.join n).block (m.join n) (Sum.elim x y) (Sum.elim v w)
            (Sum.elim x y) (Sum.elim v w) A = (m.block m x v x v A + m.block n x v y w A) +
            (n.block m y w x v A + n.block n y w y w A) := by
        simp only [block,Fintype.sum_sum_type,join,Sum.elim_inl,Sum.elim_inr,
            Finset.sum_add_distrib]
        ring
    rw [e,n.block_comm m y w x v]
    ring

omit [Nonempty ι] [Nonempty κ] in
theorem block_nonneg (x v : ι → ℝ) (y w : κ → ℝ) (A : Cloud)
        (p : ∀ i j, 0 ≤ A.kernel (x i) (y j)) : 0 ≤ m.block n x v y w A := by
    exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
        mul_nonneg (mul_nonneg (mul_pos (m.pos i) (n.pos j)).le (sq_nonneg _)) (p i j)

def mean (x : ι → ℝ) := (∑ i, m.w i*x i)/m.total

def center (x : ι → ℝ) (i : ι) := x i-m.mean x

def scatter (x : ι → ℝ) := ∑ i, m.w i*(m.center x i)^2

theorem mass_mean (x : ι → ℝ) : m.total * m.mean x = ∑ i, m.w i*x i :=
    mul_div_cancel₀ _ m.positive.ne'

theorem scatter_eq (v : ι → ℝ) :
        m.scatter v = (∑ i, m.w i*v i^2) - m.total * m.mean v ^ 2 := by
    have e (i : ι) : m.w i * m.center v i ^ 2 =
            m.w i*v i^2 - m.w i*v i*(2*m.mean v) + m.w i*m.mean v^2 := by
        unfold center
        ring
    simp only [scatter,e,Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.sum_mul]
    rw [← m.mass_mean v]
    unfold total
    ring

theorem scatter_pair (v : ι → ℝ) :
        (∑ i, ∑ j, m.w i*m.w j*(v i-v j)^2) = 2*m.total*m.scatter v := by
    have e (i j : ι) : m.w i*m.w j*(v i-v j)^2 =
            m.w i*v i^2*m.w j + m.w i*(m.w j*v j^2) -
                (2*m.w i*v i)*(m.w j*v j) := by ring
    simp_rw [e]
    simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,
        ← Finset.sum_mul]
    rw [scatter_eq]
    simp_rw [mul_assoc 2 (m.w _) _,← Finset.mul_sum]
    rw [← m.mass_mean v]
    unfold total
    ring

theorem block_floor (x v : ι → ℝ) (A : Cloud)
        (p : ∀ i j, 0.25 ≤ m.total*(A.kernel (x i) (x j) -
            (m.cloud x).kernel (x i) (x j)/2)) :
        0.5*m.scatter v ≤ m.block m x v x v A - m.hess x v/2 := by
    apply le_of_mul_le_mul_left _ m.positive
    rw [show m.total * (0.5*m.scatter v) = 0.25*(2*m.total*m.scatter v) by ring,
        ← m.scatter_pair]
    unfold hess block
    simp only [Finset.sum_div,← Finset.sum_sub_distrib,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    apply Finset.sum_le_sum
    intro j _
    have q := mul_nonneg (mul_pos (m.pos i) (m.pos j)).le (sq_nonneg (v i-v j))
    linarith only [mul_le_mul_of_nonneg_right (p i j) q]

end Weights

end

end Witsenhausen.Anchor
