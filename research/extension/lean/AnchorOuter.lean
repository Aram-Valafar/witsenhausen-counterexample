import AnchorPairSupport

/-! The last pair in the eleven-band calibration. The width and mass
ratio exceed the earlier domain. The isolated kernel bound also covers both endpoints. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud.Outer

structure Box (m n l r u v : ℝ) : Prop where
    left : r-l ≤ 0.412
    right : v-u ≤ 0.412
    gap : 7 ≤ u-r
    span : v-l ≤ 9.75
    small : m ≤ 15000*n
    large : n ≤ 15000*m

structure Joint (A B : Cloud) (l r u v : ℝ) : Prop where
    left : A.Within l r
    right : B.Within u v
    zone : Box A.mass B.mass l r u v

variable {A B : Cloud} {l r u v a b : ℝ}

theorem Joint.reverse (h : Joint A B l r u v) :
        Joint B.mirror A.mirror (-v) (-u) (-r) (-l) := by
    refine ⟨h.right.mirror,h.left.mirror,?_⟩
    rw [mass_mirror,mass_mirror]
    have z := h.zone
    exact ⟨by linarith [z.right],by linarith [z.left],by linarith [z.gap],
        by linarith [z.span],z.large,z.small⟩

theorem Joint.rebase (h : Joint A B l r u v) (x : ℝ) :
        Joint (A.rebase x) (B.rebase x) (l-x) (r-x) (u-x) (v-x) := by
    refine ⟨h.left.rebase x,h.right.rebase x,?_⟩
    rw [mass_rebase,mass_rebase]
    have z := h.zone
    exact ⟨by linarith [z.left],by linarith [z.right],by linarith [z.gap],
        by linarith [z.span],z.small,z.large⟩

def alphaK : ℝ := 2*0.916856*(2*0.9593-1)
def betaK : ℝ := 2*0.916856*0.9593^2+0.042436

theorem bare_minor {b y g v : ℝ} (q : b^2 ≤ 0.042436) (w : v ≤ 0.042436) :
        0.79638 + ((y+g)*(alphaK*y - betaK*(y+g)) - (alphaK-betaK*(1+v))) ≤
            bare b y g := by
    have f := mul_nonneg (sub_nonneg.mpr q) (sq_nonneg (y+g))
    have j := sq_nonneg (y-0.9593*(y+g))
    have i := sq_nonneg (1-b^2-y*g-0.916856)
    unfold alphaK betaK bare
    linarith only [q,w,f,i,j]

theorem single_kernel (w : A.Within l r) {b : ℝ} (e : b^2 ≤ 0.042436)
        (a : r-l ≤ 0.412) : 0.763 ≤ A.mass * A.kernel (-b) b := by
    let f (y : ℝ) := alphaK*y - betaK*(y+A.predict y)
    let g (y : ℝ) := alphaK - betaK*(1+A.spread y)
    have p : Moderate f := ((moderate_const _).mul moderate_id).sub
        ((moderate_const _).mul (moderate_id.add w.bounded_predict))
    have q : Moderate g := (moderate_const _).sub
        ((moderate_const _).mul ((moderate_const _).add w.bounded_spread))
    have d (y : ℝ) : HasDerivAt f (g y) y := by
        have j := hasDerivAt_id' y
        apply ((j.const_mul alphaK).sub ((j.add (A.predict_deriv y)).const_mul betaK)).congr_deriv
        simp [g]
    obtain ⟨i,z⟩ := w.drift_zero p q d
    have j := (w.inv_bound.integrable 0 1).const_mul 0.79638
    have t := (w.bare_mod b).integrable 0 1
    have o (y : ℝ) : 0.79638*A.invW y + A.drift f g y ≤
            bare b y (A.predict y)*A.invW y := by
        have h : A.spread y ≤ 0.042436 := by
            have l := pow_le_pow_left₀ (sub_nonneg.mpr w.lt) a 2
            linarith only [l,w.spread y]
        unfold drift f g
        rw [← add_mul]
        exact mul_le_mul_of_nonneg_right (bare_minor e h) (A.invW_pos _).le
    have low := integral_mono (j.add i) t o
    simp only [Pi.add_apply] at low
    rw [integral_add j i,z,add_zero,integral_const_mul] at low
    have s := mul_le_mul_of_nonneg_left low A.mass_pos.le
    have E : 0.9582 ≤ Real.exp (-(b^2)) := by
        have j := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ -0.042436/8+1)
            (Real.add_one_le_exp (-0.042436/8)) 8
        rw [← Real.exp_nat_mul] at j
        apply le_trans (by norm_num : (0.9582:ℝ) ≤ (-0.042436/8+1)^8)
        exact j.trans (Real.exp_le_exp.mpr (by norm_num; linarith only [e]))
    rw [kernel_bare,mul_left_comm]
    apply le_trans (b := 0.9582*0.79638) (by norm_num)
    exact mul_le_mul E (by linarith only [s,w.inv_total]) (by norm_num) (Real.exp_pos _).le

theorem single (w : A.Within l r) (d : r-l ≤ 0.412)
        (x : a ∈ Icc l r) (y : b ∈ Icc l r) : 0.763 ≤ A.mass * A.kernel a b := by
    let i := (a+b)/2
    let j := (b-a)/2
    have e : |j| ≤ 0.206 := abs_le.mpr
        ⟨by unfold j; linarith [y.1,x.2],by unfold j; linarith [x.1,y.2]⟩
    have f : j^2 ≤ 0.042436 := by
        linarith only [sq_abs j,pow_le_pow_left₀ (abs_nonneg j) e 2]
    have k := single_kernel (w.rebase i) f (by linarith)
    rwa [mass_rebase,show -j = a-i by unfold i j; ring,
        show j = b-i by unfold i j; ring,kernel_rebase] at k

def OppositeCells : Prop :=
    ∀ m n l r u v b : ℝ, 0 < m → 0 < n → Box m n l r u v →
        -b ∈ Icc l r → b ∈ Icc u v →
        AcrossCell m n l r u v b

variable {A B : Cloud} {l r u v b a : ℝ}

theorem Joint.positive_ray (s : Joint A B l r u v) (k : OppositeCells)
        (p : -b ∈ Icc l r) (q : b ∈ Icc u v) :
        0 ≤ ∫ y in Ici (0:ℝ),
            moment b y ((A.merge B).second y)*(A.merge B).invW y ∂noise := by
    obtain ⟨T,L,H,c,d,i,j,t,e,f,g⟩ := k _ _ _ _ _ _ _ A.mass_pos B.mass_pos s.zone
        p q
    have m : ∀ᵐ x ∂(A.merge B).μ, x^2 ∈ Icc (L^2) (H^2) := ae_add_measure_iff.mpr
        ⟨s.left.bound.mono fun x h => e x (.inl h),s.right.bound.mono fun x h => e x (.inr h)⟩
    exact side_nonneg (merge_sign s.left s.right t) (second_range m)
        ((s.left.merge s.right).moment_form b).1 i j f g

theorem Joint.both_rays (s : Joint A B l r u v) (k : OppositeCells)
        (p : -b ∈ Icc l r) (q : b ∈ Icc u v) : 0 ≤ (A.merge B).kernel (-b) b := by
    have j := s.positive_ray k p q
    have i := s.reverse.positive_ray k
        (show -b ∈ Icc (-v) (-u) from
            ⟨neg_le_neg q.2,neg_le_neg q.1⟩) (by constructor <;> linarith [p.1,p.2])
    haveI : NoAtoms noise := noAtoms_gaussianReal one_ne_zero
    rw [← merge_mirror,merge_comm B A,moment_mirror,integral_Iic_eq_integral_Iio] at i
    obtain ⟨t,e⟩ := (s.left.merge s.right).moment_form b
    rw [e,← integral_add_compl measurableSet_Ici t,compl_Ici]
    exact mul_nonneg (Real.exp_pos _).le (add_nonneg j i)

theorem Joint.cross_kernel (s : Joint A B l r u v) (k : OppositeCells)
        (p : a ∈ Icc l r) (q : b ∈ Icc u v) : 0 ≤ (A.merge B).kernel a b := by
    let x := (a+b)/2
    let y := (b-a)/2
    have t := (s.rebase x).both_rays k
       
        (show -y ∈ Icc (l-x) (r-x) by unfold x y; constructor <;> linarith [p.1,p.2])
        (by unfold x y; constructor <;> linarith [q.1,q.2])
    rwa [← merge_rebase,show -y = a-x by unfold x y; ring,
        show y = b-x by unfold x y; ring,kernel_rebase] at t

end Cloud.Outer

end

end Witsenhausen.Anchor
