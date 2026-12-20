import AnchorInverse

/-! The second exterior projection, including the incoming quadratic
debit and the handoff to the third crossing. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {a b c t : ℝ}

structure SecondEnd (s g : ℝ → ℝ) (a b : ℝ) : Prop extends Reaches .second s g a b where
    span : b-a ∈ Ioo (4.9375:ℝ) 8.25
    range : b ∈ Ioo (9.9375:ℝ) 21.245
    band : Smooth s g a b 0.0402 0.332
    enter : Starts .third s g b

theorem FirstEnd.second_start (w : FirstEnd s g t c a)
        (q : 5.157 < rightLim s a-leftLim s a) : Starts .second s g a :=
    ⟨w.facing,Level.valid_second,⟨w.out.le,w.start_end.2.2.le⟩,w.offset,q,w.risk_lt,w.price⟩

structure SecondCells : Prop where
    level : Level.second.Cells
    projection : SecondProjection
    slope : SecondSlope

theorem second_jump (w : Starts .second s g a) (f : FloorCells) (m : GaussianCells)
        (z : SecondCells) (t : RankCells) : ∃ b, SecondEnd s g a b := by
    obtain ⟨b,r⟩ := w.reach f z.level
    obtain ⟨h,sp,br⟩ := r.tests f t.second
    have l : 4.535 ≤ b-a := by
        have u : 19/8 < rightLim s a-a := w.offset.1
        linarith
    have mom := r.early_moments br z.projection.rough (by norm_num) (by norm_num)
    have x : leftLim s b-rightLim s a ≤ 7/8 := sub_le_iff_le_add'.mpr r.left
    have y := r.initial_price (v := 7/8) le_rfl (by linarith)
    have p : 79/16 < rightLim s b-rightLim s a :=
        z.projection.initial _ (r.entry h (by simp) br sp x mom y)
    have i := second_narrow z.slope m r h l p.le
    have j := r.smooth_moments z.projection.sharp w.region.1 i.ruling (by norm_num) (by norm_num)
    have e := r.growth i.ruling (v := 90/512) (by norm_num) (by linarith)
        (by norm_num [Level.second])
    obtain ⟨u,q⟩ := z.projection.final _ (r.entry h (by simp) br p i.width.le j e)
    have a₁ : a ∈ Icc (5:ℝ) 12.995 := w.region
    have c := w.offset
    change rightLim s a - a ∈ Ioo (19/8:ℝ) 4 at c
    have a₂ : b-rightLim s a ∈ Ioo (41/16:ℝ) 4.25 := u.length
    have len : b-a ∈ Ioo (4.9375:ℝ) 8.25 :=
        ⟨by linarith only [c.1,a₂.1],by linarith only [c.2,a₂.2]⟩
    have reg : b ∈ Ioo (9.9375:ℝ) 21.245 :=
        ⟨by linarith only [a₁.1,len.1],by linarith only [a₁.2,len.2]⟩
    have d : 5.5 < rightLim s b-rightLim s a := u.spacing
    have pr := r.pressure (single_data _ _) h z.slope.final l i.width.le d.le
        i.width.le (by norm_num)
    have band := pr.complete m len.2.le i.ruling z.slope.sharp
        (show (0.0402:ℝ)*8.25 < 0.332 by norm_num)
    have gap : 5.168 < rightLim s b-leftLim s b := by linarith only [d,band.width]
    have price : envelope s g b < 0.73 := by
        rw [← price_eq w.facing r.lt (rightLim s a)]
        exact u.price
    exact ⟨b,r,len,reg,band,w.facing,Level.valid_third,⟨reg.1.le,reg.2.le⟩,q,gap,u.risk,price⟩

end

end Witsenhausen.Anchor
