import AnchorOuterKernel

/-! Finite displacement supports for ordinary, last and isolated bands.
The segment uses the actual masses, including at the shifted trial. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Cloud Weights

structure Cells : Prop where
    common : KernelCells
    wide : Outer.SameCells
    cross : Outer.OppositeCells

def Range (last : Bool) (m n l r u v : ℝ) : Prop :=
    if last then Outer.Box m n l r u v else Rates m n l r u v

theorem Range.blend {last : Bool} {m n l r u v L R U V t : ℝ}
        (a : Range last m n l r u v) (b : Range last m n L R U V)
        (p : t ∈ Icc (0:ℝ) 1) (j : 0 < m) (k : 0 < n) :
        Range last m n (blendAt t l L) (blendAt t r R) (blendAt t u U) (blendAt t v V) := by
    cases last
    · exact Rates.blend a b p j k
    change Outer.Box .. at a b ⊢
    refine ⟨?_,?_,?_,?_,a.small,a.large⟩ <;> rw [blendAt_sub]
    · exact (blendAt_le p a.left b.left).trans_eq (blendAt_const t _)
    · exact (blendAt_le p a.right b.right).trans_eq (blendAt_const t _)
    · exact (blendAt_const t _).ge.trans (blendAt_le p a.gap b.gap)
    · exact (blendAt_le p a.span b.span).trans_eq (blendAt_const t _)

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
variable {m : Weights ι} {n : Weights κ} {a x : ι → ℝ} {b y : κ → ℝ} {last : Bool}
variable {l r u v L R U V : ℝ}

theorem lower (c : Cells) (e : Range last m.total n.total l r u v)
        (f : ∀ i, x i ∈ Icc l r) (g : ∀ i, y i ∈ Icc u v) (d : ι → ℝ) (w : κ → ℝ) :
        0.5 * (m.scatter d+n.scatter w) ≤ m.pairHess n x d y w := by
    cases last
    · exact Pair.lower ⟨l,r,u,v,e,f,g⟩ c.common d w
    have j : Outer.Joint (m.cloud x) (n.cloud y) l r u v :=
        ⟨m.within f,n.within g,by rw [Weights.mass,Weights.mass]; exact e⟩
    let A := (m.cloud x).merge (n.cloud y)
    have l1 := m.block_floor x d A (fun i k => by
        simpa only [Weights.mass] using j.same_kernel c.wide (f i) (f k))
    have l2 := n.block_floor y w A (fun i k => by
        simpa only [Weights.mass] using j.right_kernel c.wide (g i) (g k))
    have l3 := m.block_nonneg n x d y w A (fun i k =>
        j.cross_kernel c.cross (f i) (g k))
    rw [pairHess,pair_expansion]
    unfold A at *
    linarith only [l1,l2,l3]

theorem quadratic {F G H : ℝ → ℝ} {S : ℝ}
        (p : ∀ t, HasDerivAt F (G t) t) (q : ∀ t, HasDerivAt G (H t) t)
        (r : ∀ t ∈ Icc (0:ℝ) 1, 0.5*S ≤ H t) : F 0 + G 0 + 0.25*S ≤ F 1 := by
    let f (t : ℝ) := F t - 0.25*t^2*S
    let g (t : ℝ) := G t - 0.5*t*S
    let h (t : ℝ) := H t - 0.5*S
    have d (t : ℝ) : HasDerivAt f (g t) t := by
        apply ((p t).sub ((((hasDerivAt_id' t).pow 2).const_mul 0.25).mul_const S)).congr_deriv
        norm_num [g]
        left
        ring
    have e (t : ℝ) : HasDerivAt g (h t) t := by
        apply ((q t).sub (((hasDerivAt_id' t).const_mul 0.5).mul_const S)).congr_deriv
        norm_num [h]
    have u := tangent (convex_slope d e fun t ht => sub_nonneg.mpr (r t ht))
        (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) (d 0)
    unfold f g at u
    linarith only [u]

omit [Fintype ι] [Nonempty ι] in
theorem start (a x : ι → ℝ) : move a (x-a) 0 = a := by ext i; simp [move]

omit [Fintype ι] [Nonempty ι] in
theorem finish (a x : ι → ℝ) : move a (x-a) 1 = x := by ext i; simp [move]

theorem atoms (c : Cells) (j : Range last m.total n.total l r u v)
        (k : Range last m.total n.total L R U V)
        (f : ∀ i, a i ∈ Icc l r) (g : ∀ i, b i ∈ Icc u v)
        (p : ∀ i, x i ∈ Icc L R) (q : ∀ i, y i ∈ Icc U V) :
        m.charge n a b + m.pairGrad n a (x-a) b (y-b) +
            0.25*(m.scatter (x-a)+n.scatter (y-b)) ≤ m.charge n x y := by
    have h := quadratic (m.charge_deriv n a (x-a) b (y-b))
        (m.pairGrad_deriv n a (x-a) b (y-b)) fun t ht =>
            lower c (j.blend k ht m.positive n.positive)
                (move_mem ht f p) (move_mem ht g q) (x-a) (y-b)
    simpa only [start,finish] using h

theorem isolated (m : Weights ι) (j : r-l ≤ 0.412) (k : R-L ≤ 0.412)
        (f : ∀ i, a i ∈ Icc l r) (p : ∀ i, x i ∈ Icc L R) :
        (m.cloud a).D/2 + m.gradient a (x-a)/2 + 0.25*m.scatter (x-a) ≤ (m.cloud x).D/2 := by
    have h (t : ℝ) (ht : t ∈ Icc (0:ℝ) 1) :
            0.5*m.scatter (x-a) ≤ m.hess (move a (x-a) t) (x-a)/2 := by
        have mem := move_mem ht f p
        have len : blendAt t r R - blendAt t l L ≤ 0.412 := by
            rw [blendAt_sub]
            exact (blendAt_le ht j k).trans_eq (blendAt_const t _)
        let z := move a (x-a) t
        have o := m.block_floor z (x-a) (m.cloud z) fun i j => by
            have e := Outer.single (m.within mem) len (mem i) (mem j)
            rw [Weights.mass] at e
            unfold z
            linarith only [e]
        unfold hess z at *
        linarith only [o]
    have z := quadratic (fun t => (m.D_deriv a (x-a) t).div_const 2)
        (fun t => (m.gradient_deriv a (x-a) t).div_const 2) h
    simpa only [start,finish] using z

end Cal

end

end Witsenhausen.Anchor
