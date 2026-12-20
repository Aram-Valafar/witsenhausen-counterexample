import AnchorThird

/-! The early and late fourth-jump arguments. Only the latter invokes
numeric cut ranges supplied by the preliminary shape-price calculation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {t a b y : ℝ}

structure FourthCells : Prop where
    early : Level.early.Cells
    late : Level.late.Cells
    first : Screen .early 5.3125 0.688 (163/32) 0.688 0.105 fourthDepth
    second : Screen .early 5.3125 0.461 (163/32) 0.461 0.04 fourthDepth
    last : Screen .late 5.875 0.64 5.75 0.64 0.02 fourthDepth
    rough : Rounds 1 10.125 0.105 0.064 0.0455
    sharp : Rounds 1 10.125 0.04 0.0455 0.04186
    final : Rounds 1 9.9375 0.02 0.053 0.04081

namespace ThirdEnd

variable (w : ThirdEnd s g t a b)
include w

theorem prior : AdjacentData s b fourthDepth (some (a,leftLim s a)) := by
    have e : 5.168 < rightLim s a-leftLim s a := w.reach.gap
    exact split_data w.entry.range.1.le w.reach.lt w.span.2.le
        (by linarith only [e,w.spacing])

theorem early_fourth (f : FloorCells) (m : GaussianCells) (z : FourthCells)
        (n : RankCells) (k : b ≤ 23) :
        ∃ y, y-b ∈ Ioo (5.3125:ℝ) 10.125 ∧ 4.669 < rightLim s y-leftLim s y ∧
            Smooth s g b y 0.04186 0.424 := by
    obtain ⟨y,r⟩ := (w.early k).reach f z.early
    obtain ⟨h,d,l⟩ := r.tests f n.early
    have e : y-b ∈ Ioo (5.3125:ℝ) 10.125 :=
        ⟨by linarith only [l,w.offset.1],by
          have u : y < rightLim s b+5.5 := r.stop
          linarith only [u,w.offset.2]⟩
    have t : leftLim s y-rightLim s b ≤ 0.688 := sub_le_iff_le_add'.mpr r.left
    have p := r.pressure w.prior h z.first e.1.le t d.le t (by norm_num)
    have i := p.begin m t (k := 0.064) (by norm_num) (by norm_num [inputRate,coarse])
    have v := p.complete m e.2.le i z.rough (show (0.0455:ℝ)*10.125 < 0.461 by norm_num)
    have q := r.pressure w.prior h z.second e.1.le v.width.le d.le v.width.le (by norm_num)
    have j := q.complete m e.2.le v.ruling z.sharp
        (show (0.04186:ℝ)*10.125 < 0.424 by norm_num)
    exact ⟨y,e,by linarith only [d,j.width],j⟩

theorem sharpen (z : ThirdProjection) (i : b ∈ Icc (22.3125:ℝ) 27.5)
        (j : a ∈ Icc (14.875:ℝ) 19.1875) (e : a-t ≤ 7.5) :
        b-a < 8.625 ∧ Starts .late s g b := by
    have r := w.reach
    have h := w.band.ruling
    have k := r.smooth_moments z.late j.1 h (by norm_num) (by norm_num)
    have g₁ := r.growth h (v := 91/512) (by norm_num) (by linarith only [w.length.1])
        (by norm_num [Level.third])
    have jump : Jump s b := by unfold Jump;linarith only [w.gap]
    obtain ⟨p,q⟩ := z.sharpen r.slice t (leftLim s t) w.entry.earlier i j e w.length.2
        (r.entry jump w.entry.prior.earlier w.length.1 w.spacing w.band.width.le k g₁)
    have l : b-rightLim s a < 4.4375 := p.length.2
    have d : 6.25 < rightLim s b-rightLim s a := p.spacing
    have u : rightLim s a-a < 4.1875 := r.offset.2
    have price : envelope s g b < 0.85 := by
        rw [← price_eq r.facing r.lt (rightLim s a)]
        exact p.price
    exact ⟨by linarith, r.facing,Level.valid_late,i,q,
        show 5.888 < _ by linarith only [d,w.band.width],p.risk,price⟩

theorem late_fourth (f : FloorCells) (m : GaussianCells) (z : FourthCells)
        (n : RankCells) (k : Starts .late s g b) :
        ∃ y, y-b ∈ Ioo (5.875:ℝ) 9.9375 ∧ 5.344 < rightLim s y-leftLim s y ∧
            5.75 < rightLim s y-rightLim s b ∧ Smooth s g b y 0.04081 0.406 := by
    obtain ⟨y,r⟩ := k.reach f z.late
    obtain ⟨h,d,l⟩ := r.tests f n.late
    have j : rightLim s b-b ∈ Ioo (2.875:ℝ) 4.4375 := k.offset
    have v : y < rightLim s b+5.5 := r.stop
    have e : y-b ∈ Ioo (5.875:ℝ) 9.9375 :=
        ⟨by linarith only [l,j.1],by linarith only [v,j.2]⟩
    have t : leftLim s y-rightLim s b ≤ 0.64 := sub_le_iff_le_add'.mpr r.left
    have p := r.pressure w.prior h z.last e.1.le t d.le t (by norm_num)
    have u := p.begin m t (k := 0.053) (by norm_num) (by norm_num [inputRate,coarse])
    have q := p.complete m e.2.le u z.final
        (show (0.04081:ℝ)*9.9375 < 0.406 by norm_num)
    exact ⟨y,e,by linarith only [d,q.width],d,q⟩

end ThirdEnd

end

end Witsenhausen.Anchor
