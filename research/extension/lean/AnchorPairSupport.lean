import AnchorPairZone

/-! Trial support for arbitrary projected atoms, including the two
independent mean directions. The numerical cells enter only in the
second-derivative bound along the segment. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

open Cloud

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
variable (m : Weights ι) (n : Weights κ)

def charge (a : ι → ℝ) (b : κ → ℝ) := (m.cloud a).C (n.cloud b)

def pairGrad (x v : ι → ℝ) (y w : κ → ℝ) :=
    (m.join n).gradient (Sum.elim x y) (Sum.elim v w) -
        m.gradient x v/2 - n.gradient y w/2

omit [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ] in
theorem move_join (a v : ι → ℝ) (b w : κ → ℝ) (t : ℝ) :
        move (Sum.elim a b) (Sum.elim v w) t =
            Sum.elim (move a v t) (move b w t) := by
    ext i
    cases i <;> rfl

theorem charge_deriv (a v : ι → ℝ) (b w : κ → ℝ) (t : ℝ) :
        HasDerivAt (fun u => m.charge n (move a v u) (move b w u))
            (m.pairGrad n (move a v t) v (move b w t) w) t := by
    have h := (m.join n).D_deriv (Sum.elim a b) (Sum.elim v w) t
    simp_rw [move_join,merge] at h
    exact (h.sub ((m.D_deriv a v t).div_const 2)).sub ((n.D_deriv b w t).div_const 2)

theorem pairGrad_deriv (a v : ι → ℝ) (b w : κ → ℝ) (t : ℝ) :
        HasDerivAt (fun u => m.pairGrad n (move a v u) v (move b w u) w)
            (m.pairHess n (move a v t) v (move b w t) w) t := by
    have h := (m.join n).gradient_deriv (Sum.elim a b) (Sum.elim v w) t
    simp_rw [move_join] at h
    exact (h.sub ((m.gradient_deriv a v t).div_const 2)).sub
        ((n.gradient_deriv b w t).div_const 2)

def slopeAt (a : ι → ℝ) (A : Cloud) (i : ι) :=
    velocity A.predict (a i) - velocity (m.cloud a).predict (a i)/2

def linear (a v : ι → ℝ) (A : Cloud) := ∑ i, m.w i * m.slopeAt a A i * v i

theorem pairGrad_eq (a v : ι → ℝ) (b w : κ → ℝ) :
        let Q := (m.cloud a).merge (n.cloud b)
        m.pairGrad n a v b w = m.linear a v Q + n.linear b w Q := by
    intro Q
    have e (p : ι → ℝ) :
            (∑ i, m.w i * v i * p i) - m.gradient a v/2 =
            ∑ i, m.w i * (p i - velocity (m.cloud a).predict (a i)/2) * v i := by
        rw [gradient,Finset.sum_div,← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro i _
        ring
    have f (p : κ → ℝ) :
            (∑ i, n.w i * w i * p i) - n.gradient b w/2 =
            ∑ i, n.w i * (p i - velocity (n.cloud b).predict (b i)/2) * w i := by
        rw [gradient,Finset.sum_div,← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro i _
        ring
    rw [pairGrad,gradient,m.merge,Fintype.sum_sum_type]
    simp only [Sum.elim_inl,Sum.elim_inr,join]
    unfold linear slopeAt Q
    rw [← e (fun i => velocity ((m.cloud a).merge (n.cloud b)).predict (a i)),
        ← f (fun i => velocity ((m.cloud a).merge (n.cloud b)).predict (b i))]
    ring

def impulse (a : ι → ℝ) (A : Cloud) := ∑ i, m.w i * m.slopeAt a A i

theorem impulse_cancel (a : ι → ℝ) (b : κ → ℝ) :
        let Q := (m.cloud a).merge (n.cloud b)
        m.impulse a Q + n.impulse b Q = 0 := by
    intro Q
    have h := (m.join n).translate (Sum.elim a b)
    rw [m.merge,Fintype.sum_sum_type] at h
    simp only [Sum.elim_inl,Sum.elim_inr,join] at h
    unfold impulse slopeAt Q
    simp only [mul_sub,← mul_div_assoc,Finset.sum_sub_distrib,← Finset.sum_div,
        m.translate,n.translate]
    simpa only [zero_div,sub_zero] using h

variable {m n} {a x : ι → ℝ} {b y : κ → ℝ}

theorem Pair.support (j : m.Pair n a b) (k : m.Pair n x y) (c : KernelCells) :
        m.charge n a b + m.pairGrad n a (x-a) b (y-b) +
            0.25*(m.scatter (x-a)+n.scatter (y-b)) ≤ m.charge n x y := by
    let v := x-a
    let w := y-b
    let S := m.scatter v+n.scatter w
    let f (t : ℝ) := m.charge n (move a v t) (move b w t) - 0.25*t^2*S
    let g (t : ℝ) := m.pairGrad n (move a v t) v (move b w t) w - 0.5*t*S
    let h (t : ℝ) := m.pairHess n (move a v t) v (move b w t) w - 0.5*S
    have d (t : ℝ) : HasDerivAt f (g t) t := by
        have e := (((hasDerivAt_id' t).pow 2).const_mul 0.25).mul_const S
        apply ((m.charge_deriv n a v b w t).sub e).congr_deriv
        norm_num [g]
        left
        ring
    have e (t : ℝ) : HasDerivAt g (h t) t := by
        have r := ((hasDerivAt_id' t).const_mul 0.5).mul_const S
        apply ((m.pairGrad_deriv n a v b w t).sub r).congr_deriv
        norm_num [h]
    have l : ∀ t ∈ Icc (0:ℝ) 1, 0 ≤ h t := fun t ht =>
        sub_nonneg.mpr ((j.blend k ht).lower c v w)
    have u := tangent (convex_slope d e l) (left_mem_Icc.mpr zero_le_one)
        (right_mem_Icc.mpr zero_le_one) (d 0)
    have z₁ : move a v 1 = x := by ext i; simp [move,v]
    have z₂ : move b w 1 = y := by ext i; simp [move,w]
    have w₁ : move a v 0 = a := by ext i; simp [move]
    have w₂ : move b w 0 = b := by ext i; simp [move]
    unfold f g at u
    rw [z₁,z₂,w₁,w₂] at u
    unfold S v w at u
    linarith only [u]

end Weights

end

end Witsenhausen.Anchor
