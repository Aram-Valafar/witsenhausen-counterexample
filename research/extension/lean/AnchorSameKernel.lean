import AnchorSameRatio

/-! Within-band interaction for a pair of populations, using the
unrounded test inputs. No coordinate of a rank profile is fixed. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B : Cloud} {l r u v b a x : ℝ}

theorem correction_eq (A B : Cloud) (b y : ℝ) :
        A.correction B b y = A.mass * (
            moment b y ((A.merge B).second y)*(A.merge B).invW y -
            moment b y (A.second y)*A.invW y) := by
    have j : (A.merge B).invW y = (1-A.share B y)*A.invW y := by
        rw [invW,invW,weight,weight,share,merge_den,inv_div,inv_div]
        have p := A.den_pos y
        have q := B.den_pos y
        field_simp
        ring
    have e : (A.merge B).second y =
            (1-A.share B y)*A.second y + A.share B y*B.second y := by
        linarith only [A.share_second B y]
    rw [correction,difference,j,e]
    ring

theorem Same.integral (s : Same A B l r u v b) :
        Integrable (A.correction B b) noise ∧
        A.mass*(A.merge B).kernel (-b) b - A.mass*A.kernel (-b) b =
            Real.exp (-(b^2)) * ∫ y, A.correction B b y ∂noise := by
    obtain ⟨i,e⟩ := (s.left.merge s.right).moment_form b
    obtain ⟨j,f⟩ := s.left.moment_form b
    rw [show A.correction B b = _ from funext (correction_eq A B b)]
    refine ⟨(i.sub' j).const_mul _,?_⟩
    rw [e,f,integral_const_mul,integral_sub i j]
    ring

theorem Same.compare (s : Same A B l r u v b) (k : SameCells) :
        -0.156 ≤ ∫ y, A.correction B b y ∂noise := by
    obtain ⟨t,ht,p⟩ := s.crossing_at k.cross
    let d := B.predict t-A.predict t
    have hd : d ∈ Icc (5.125:ℝ) 10 :=
        ⟨s.zone.gap.trans (s.predict_gap t),
            (sub_le_sub (s.right.predict t).2 (s.left.predict t).1).trans s.zone.span⟩
    let f (y : ℝ) := upperW y * pane t d y
    have i : IntegrableOn f (Icc 0 8) noise :=
        (pane_cont t d).continuousOn.integrableOn_compact isCompact_Icc
    have j := ((A.ratioW_cont.mul (pane_cont t d)).continuousOn.integrableOn_compact
        (μ := noise) (K := Icc (0:ℝ) 8) isCompact_Icc)
    have l := prefix_pay i A.ratioW_cont (by norm_num : (-0.155:ℝ) ≤ 0)
        (fun y hy => ⟨(A.ratioW_pos _).le,s.ratio_le hy.1⟩) s.ratio_antitone
        (k.partials _ ht d hd)
    have o := l.trans (integral_mono j s.integral.1.restrict (s.pane_le p))
    have m : IntegrableOn shell (Icc (0:ℝ) 8)ᶜ noise := by
        by_contra e
        exact k.tails.1.ne' (integral_undef e)
    have w := integral_mono m.neg s.integral.1.restrict (s.outside p ht.1)
    change (∫ y in (Icc (0:ℝ) 8)ᶜ, -shell y ∂noise) ≤ _ at w
    rw [integral_neg] at w
    rw [← integral_add_compl (s := Icc (0:ℝ) 8) measurableSet_Icc s.integral.1]
    linarith only [w,o,k.tails.2]

theorem Same.result (s : Same A B l r u v b) (k : SameCells) :
        0.25 ≤ A.mass*((A.merge B).kernel (-b) b - A.kernel (-b) b/2) := by
    have z := s.left.single_kernel s.basic.2.2.2.2.2 s.zone.left
    have y := mul_le_mul_of_nonneg_left (s.compare k) (Real.exp_pos (-(b^2))).le
    rw [← s.integral.2] at y
    have e : Real.exp (-(b^2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
    linarith only [y,e,z]

theorem Two.rebase (h : Two A B l r u v) (x : ℝ) :
        Two (A.rebase x) (B.rebase x) (l-x) (r-x) (u-x) (v-x) := by
    refine ⟨h.left.rebase x,h.right.rebase x,?_⟩
    rw [mass_rebase,mass_rebase]
    have z := h.zone
    refine ⟨by linarith [z.left],by linarith [z.right],by linarith [z.gap],
        by linarith [z.span],?_,?_⟩
    · rw [sub_sub_sub_cancel_right]
      exact z.small
    · rw [sub_sub_sub_cancel_right]
      exact z.large

theorem Two.same_le (h : Two A B l r u v) (k : SameCells)
        (p : A.mass ≤ 8000*B.mass) (j : a ∈ Icc l r) (i : b ∈ Icc l r) (s : a ≤ b) :
        0.25 ≤ A.mass*((A.merge B).kernel a b - A.kernel a b/2) := by
    let x := (a+b)/2
    let y := (b-a)/2
    have t : Same (A.rebase x) (B.rebase x) (l-x) (r-x) (u-x) (v-x) y :=
        ⟨h.rebase x,by rw [mass_rebase,mass_rebase]; exact p,by unfold x y; linarith [j.1],
            by unfold x y; linarith [i.2],by unfold y; linarith⟩
    have w := t.result k
    rwa [mass_rebase,← merge_rebase,show -y = a-x by unfold x y; ring,
        show y = b-x by unfold x y; ring,kernel_rebase,kernel_rebase] at w

theorem Two.same_kernel (h : Two A B l r u v) (k : SameCells)
        (p : A.mass ≤ 8000*B.mass) (j : a ∈ Icc l r) (i : b ∈ Icc l r) :
        0.25 ≤ A.mass*((A.merge B).kernel a b - A.kernel a b/2) := by
    rcases le_total a b with f|f
    · exact h.same_le k p j i f
    rw [kernel_comm,kernel_comm A]
    exact h.same_le k p i j f

theorem Two.right_kernel (h : Two A B l r u v) (k : SameCells)
        (p : B.mass ≤ 8000*A.mass) (j : a ∈ Icc u v) (i : b ∈ Icc u v) :
        0.25 ≤ B.mass*((A.merge B).kernel a b - B.kernel a b/2) := by
    have z := h.reverse.same_kernel k (by rw [mass_mirror,mass_mirror];exact p)
        (show -a ∈ Icc (-v) (-u) from ⟨neg_le_neg j.2,neg_le_neg j.1⟩)
        (show -b ∈ Icc (-v) (-u) from ⟨neg_le_neg i.2,neg_le_neg i.1⟩)
    rwa [mass_mirror,← merge_mirror,kernel_mirror,kernel_mirror,merge_comm] at z

end Cloud

end

end Witsenhausen.Anchor
