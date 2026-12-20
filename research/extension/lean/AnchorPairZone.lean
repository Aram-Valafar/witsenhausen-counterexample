import AnchorHessian

/-! Common domain for an actual pair of projected populations and a
trial. The width, gap and span use one system of endpoints throughout. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

structure Rates (m n l r u v : ℝ) : Prop extends Zone m n l r u v where
    small8 : m ≤ 8000*n
    large8 : n ≤ 8000*m

theorem oddsLimit_mono {x y : ℝ} (p : 5.125 ≤ x) (q : x ≤ y) : oddsLimit x ≤ oddsLimit y := by
    unfold oddsLimit
    have u := pow_le_pow_left₀ (show 0 ≤ x-1.57 by linarith) (sub_le_sub_right q 1.57) 2
    exact Real.exp_le_exp.mpr (by linarith only [u])

def blendAt (t a b : ℝ) := (1-t)*a+t*b

theorem blendAt_le {t a b c d : ℝ} (p : t ∈ Icc (0:ℝ) 1)
        (x : a ≤ c) (y : b ≤ d) : blendAt t a b ≤ blendAt t c d :=
    add_le_add (mul_le_mul_of_nonneg_left x (sub_nonneg.mpr p.2)) (mul_le_mul_of_nonneg_left y p.1)

theorem blendAt_const (t a : ℝ) : blendAt t a a = a := by unfold blendAt; ring

theorem blendAt_sub (t a b c d : ℝ) :
        blendAt t a b - blendAt t c d = blendAt t (a-c) (b-d) := by unfold blendAt;ring

theorem Rates.blend {m n l r u v L R U V t : ℝ}
        (a : Rates m n l r u v) (b : Rates m n L R U V) (p : t ∈ Icc (0:ℝ) 1)
        (j : 0 < m) (k : 0 < n) :
        Rates m n (blendAt t l L) (blendAt t r R) (blendAt t u U) (blendAt t v V) := by
    have e : min (u-r) (U-R) ≤ blendAt t u U - blendAt t r R := by
        rw [blendAt_sub]
        exact (blendAt_const t _).ge.trans (blendAt_le p (min_le_left _ _) (min_le_right _ _))
    have z : 5.125 ≤ min (u-r) (U-R) := le_min a.gap b.gap
    have s : m ≤ oddsLimit (min (u-r) (U-R))*n := by
        rcases le_total (u-r) (U-R) with c|c
        · rw [min_eq_left c]; exact a.small
        · rw [min_eq_right c]; exact b.small
    have g : n ≤ oddsLimit (min (u-r) (U-R))*m := by
        rcases le_total (u-r) (U-R) with c|c
        · rw [min_eq_left c]; exact a.large
        · rw [min_eq_right c]; exact b.large
    refine ⟨⟨?_,?_,z.trans e,?_,s.trans (mul_le_mul_of_nonneg_right
        (oddsLimit_mono z e) k.le),g.trans (mul_le_mul_of_nonneg_right
        (oddsLimit_mono z e) j.le)⟩,a.small8,a.large8⟩
    · rw [blendAt_sub]
      exact (blendAt_le p a.left b.left).trans_eq (blendAt_const t _)
    · rw [blendAt_sub]
      exact (blendAt_le p a.right b.right).trans_eq (blendAt_const t _)
    · rw [blendAt_sub]
      exact (blendAt_le p a.span b.span).trans_eq (blendAt_const t _)

end Cloud

structure KernelCells : Prop where
    same : Cloud.SameCells
    opposite : Cloud.OppositeCells

namespace Weights

open Cloud

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
variable (m : Weights ι) (n : Weights κ)

def Pair (x : ι → ℝ) (y : κ → ℝ) : Prop :=
    ∃ l r u v, Rates m.total n.total l r u v ∧
        (∀ i, x i ∈ Icc l r) ∧ ∀ j, y j ∈ Icc u v

def pairHess (x v : ι → ℝ) (y w : κ → ℝ) :=
    (m.join n).hess (Sum.elim x y) (Sum.elim v w) - m.hess x v/2 - n.hess y w/2

omit [Fintype ι] [Nonempty ι] in
theorem move_mem {l r L R t : ℝ} {x a : ι → ℝ}
        (p : t ∈ Icc (0:ℝ) 1) (h : ∀ i, a i ∈ Icc l r) (k : ∀ i, x i ∈ Icc L R)
        (i : ι) : move a (x-a) t i ∈ Icc (blendAt t l L) (blendAt t r R) := by
    rw [show move a (x-a) t i = blendAt t (a i) (x i) by
        simp only [move,Pi.sub_apply,blendAt]; ring]
    exact ⟨blendAt_le p (h _).1 (k _).1,blendAt_le p (h _).2 (k _).2⟩

variable {m n} {x a : ι → ℝ} {y b : κ → ℝ}

theorem Pair.blend (h : Pair m n a b) (k : Pair m n x y) {t : ℝ} (p : t ∈ Icc (0:ℝ) 1)
        : Pair m n (move a (x-a) t) (move b (y-b) t) := by
    obtain ⟨l,r,u,v,e,f,g⟩ := h
    obtain ⟨L,R,U,V,z,i,j⟩ := k
    exact ⟨_,_,_,_,e.blend z p m.positive n.positive,move_mem p f i,move_mem p g j⟩

theorem Pair.lower (h : Pair m n x y) (c : KernelCells) (v : ι → ℝ) (w : κ → ℝ) :
        0.5 * (m.scatter v + n.scatter w) ≤ m.pairHess n x v y w := by
    obtain ⟨l,r,u,t,e,f,g⟩ := h
    have j : Two (m.cloud x) (n.cloud y) l r u t :=
        ⟨m.within f,n.within g,by rw [mass,mass]; exact e.toZone⟩
    have p : (m.cloud x).mass ≤ 8000*(n.cloud y).mass := by
        rw [mass,mass];exact e.small8
    have q : (n.cloud y).mass ≤ 8000*(m.cloud x).mass := by
        rw [mass,mass];exact e.large8
    let A := (m.cloud x).merge (n.cloud y)
    have l1 := m.block_floor x v A (fun i k => by
        simpa only [mass] using j.same_kernel c.same p (f i) (f k))
    have l2 := n.block_floor y w A (fun i k => by
        simpa only [mass] using j.right_kernel c.same q (g i) (g k))
    have l3 := m.block_nonneg n x v y w A (fun i k =>
        j.cross_kernel c.opposite p q (f i) (g k))
    rw [pairHess,pair_expansion]
    unfold A at *
    linarith only [l1,l2,l3]

end Weights

end

end Witsenhausen.Anchor
