import AnchorShrinkPass

/-! From pointwise stationary equations to the physical 17-row system.
Only the exterior tests enter here. There is no cost or minimality
assumption on the two stationary roots. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Panel

open CentralNorm

variable {p q : Policy} {a c : Chart} {s : Sweep} {R : Prices} {d : ℝ}

theorem sec_domain (w : s.Checked) (u : Root p a) (v : Root q c) (h : BLBound p a q c d) :
        Actual s.model (sec s (raySize (axes s.model p a q c) (endDiff a c) d)) p a q c := by
    let t := raySize (axes s.model p a q c) (endDiff a c) d
    obtain ⟨_,hd,he,hx⟩ := covers (axes s.model p a q c) (endDiff a c) d
    have f := w.root u
    have g := w.root v
    have e : |mid (shifts true a.atCut c.atCut)| ≤ t * weight 16 := by
        rw [mid_shifts]
        exact (last_axis _ _ _ _ _).symm.le.trans (hx 16)
    have last (l : Bool) : |shifts true a.atCut c.atCut l 5| ≤ 0.743*t := by
        simp only [shifts,diff,if_true,sub_sub_sub_cancel_right]
        have k : |a.h l-c.h l| ≤ endDiff a c := by
            cases l
            · exact le_max_left _ _
            exact le_max_right _ _
        exact k.trans he
    apply Actual.make (of_root u) (of_root v) f g ⟨e,last⟩ _
        (u.core.phase.trans (by norm_num)) (v.core.phase.trans (by norm_num))
    · intro _ l z m k
      exact (h l z m k).trans
          (mul_le_mul_of_nonneg_right hd (survival_pos 40.312).le)
    intro l i j
    refine ⟨(unproject f g w.axes l i j).trans ?_,(axis_le f g l i j).trans (hx _)⟩
    exact add_le_add (hx _) (mul_le_mul_of_nonneg_right (hx _) (w.axes.nonneg _))

theorem sec_bound (w : s.Checked) (r : Differential s R)
        (u : Root p a) (v : Root q c) (h : BLBound p a q c d) :
        let X := axes s.model p a q c
        X ≤ operator X (endDiff a c) d := by
    let X := axes s.model p a q c
    let t := raySize X (endDiff a c) d
    have ht : 0 ≤ t := (covers X (endDiff a c) d).1
    intro Y i
    rcases ht.eq_or_lt with j|j
    · have e : X i ≤ t*weight i := (covers X (endDiff a c) d).2.2.2 i
      change X i ≤ factor*t * weight i
      rw [← j,mul_zero]
      rw [← j] at e
      exact e
    have k := (sec_domain w u v h).solve w.axes (r.tests t j) (r.norms w t j)
    refine Fin.lastCases ?_ (fun n => ?_) i
    · have z : |mid (shifts true a.atCut c.atCut)| ≤ (factor*t)*weight 16 := k.phase
      rw [mid_shifts] at z
      exact (last_axis _ _ _ _ _).le.trans z
    apply (bounded_axes (w.root u) (w.root v) n).2
    rintro x (rfl|⟨l,z,m,rfl,rfl⟩)
    · exact mul_nonneg (mul_nonneg (by norm_num [factor]) ht) (positive _).le
    rw [← difference]
    exact k.off l z m

theorem comparison (w : s.Checked) (r : Differential s R)
        (u : Root p a) (v : Root q c) (h : BLBound p a q c d) :
        Nonempty (System p a q c d) :=
    ⟨⟨operator,axes s.model p a q c,s.model.tangent,w.axes.nonneg,
        (last_axis _ _ _ _ _).symm.le,paired_physical (of_root u) (of_root v)
            (w.root u) (w.root v) w.axes,
        sec_bound w r u v h,op_mono,op_scale,op_test,w.axes.total⟩⟩

end Panel

structure CoreCells (s : Panel.Sweep) (R : Panel.Prices) : Prop where
    exclusion : EndGap.Cells
    start : Panel.StartCells
    shrink : s.Checked
    secant : Panel.Differential s R

theorem stageF {D : CGrid.Table} {T : TerminalGrid.Samples}
        {s : Panel.Sweep} {R : Panel.Prices}
        (u : PriorCells D T) (c : CoreCells s R) : StageF where
    outgoing _ _ _ r h := EndGap.outgoing u c.exclusion r h
    shrink _ _ _ r h e _ _ := Panel.shrink c.shrink c.start r h (h.reprice r u) e
    mass := tail_mass_test
    comparison _ _ _ _ _ f g _ d := Panel.comparison c.shrink c.secant f g d

end

end Witsenhausen.Anchor
