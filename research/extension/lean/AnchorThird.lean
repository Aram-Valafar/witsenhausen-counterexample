import AnchorSecond

/-! The third crossing. Separate the preceding signal interval from
all earlier inputs when bounding the debit of the opposite population. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {t a b c : ℝ}

def thirdDepth := Depth.split 5 8.25
def fourthDepth := Depth.split 9.9375 8.9375

structure ThirdCells : Prop where
    level : Level.third.Cells
    projection : ThirdProjection
    first : Screen .third 4.375 0.688 5.25 0.688 0.075 thirdDepth
    second : Screen .third 4.375 0.421 5.25 0.421 0.02 thirdDepth
    last : Screen .third 4.375 0.395 5.5 0.395 0.02 thirdDepth
    rough : Rounds 1 9.6875 0.075 0.061 0.04345
    sharp : Rounds 1 9.6875 0.02 0.04345 0.0407
    finish : Rounds 1 8.9375 0.02 0.0407 0.0405

structure ThirdInput (s g : ℝ → ℝ) (t a : ℝ) : Prop extends SecondEnd s g t a where
    distant : leftLim s t ≤ rightLim s a-10

theorem SecondEnd.third_input (w : SecondEnd s g t a) : ThirdInput s g t a := by
    have p : 5.157 < rightLim s t - leftLim s t := w.gap
    have q : 5.168 < rightLim s a - leftLim s a := w.enter.gap
    exact ⟨w,by linarith only [p,q,w.facing.response.monotone.rightLim_le_leftLim w.lt]⟩

theorem ThirdInput.prior (w : ThirdInput s g t a) :
        AdjacentData s a thirdDepth (some (t,leftLim s t)) :=
    split_data w.region.1 w.lt w.span.2.le w.distant

theorem ThirdInput.earlier (w : ThirdInput s g t a) :
        Earlier a (rightLim s a) t (leftLim s t) :=
    ⟨w.lt,w.span.2,w.distant⟩

theorem third_narrow (w : ThirdInput s g t a) (r : Reaches .third s g a b)
        (m : GaussianCells) (z : ThirdCells) (h : Jump s b)
        (l : 4.375 ≤ b-a) (d : 5.25 < rightLim s b-rightLim s a) :
        Smooth s g a b 0.0407 0.395 := by
    have hi : b < rightLim s a + 5.5 := r.stop
    have y : rightLim s a-a < 4.1875 := r.offset.2
    have e : b-a ≤ 9.6875 := by linarith
    have x : leftLim s b-rightLim s a ≤ 0.688 := sub_le_iff_le_add'.mpr r.left
    have p := r.pressure w.prior h z.first l x d.le x (by norm_num)
    have i := p.begin m x (k := 0.061) (by norm_num) (by norm_num [inputRate,coarse])
    have o := p.complete m e i z.rough (show (0.04345:ℝ)*9.6875 < 0.421 by norm_num)
    have q := r.pressure w.prior h z.second l o.width.le d.le o.width.le (by norm_num)
    exact q.complete m e o.ruling z.sharp (by norm_num)

structure ThirdEnd (s g : ℝ → ℝ) (t a b : ℝ) : Prop where
    entry : ThirdInput s g t a
    reach : Reaches .third s g a b
    span : b-a ∈ Ioo (5:ℝ) 8.9375
    range : b ∈ Ioo (15.125:ℝ) 30.1875
    offset : rightLim s b-b ∈ Ioo (2.625:ℝ) 4.625
    spacing : 5.5 < rightLim s b-rightLim s a
    length : b-rightLim s a ∈ Ioo (2.5:ℝ) 4.75
    band : Smooth s g a b 0.0405 0.362
    gap : 5.138 < rightLim s b-leftLim s b
    early : b ≤ 23 → Starts .early s g b

theorem third_jump (w : ThirdInput s g t a) (f : FloorCells) (m : GaussianCells)
        (z : ThirdCells) (n : RankCells) : ∃ b, ThirdEnd s g t a b := by
    obtain ⟨b,r⟩ := w.enter.reach f z.level
    obtain ⟨h,sp,br⟩ := r.tests f n.third
    have y : rightLim s a-a ∈ Ioo (2.5:ℝ) 4.1875 := r.offset
    have l : 4.375 ≤ b-a := by linarith only [y.1,br]
    have mom := r.early_moments br z.projection.rough (by norm_num) (by norm_num)
    have x : leftLim s b-rightLim s a ≤ 0.688 := sub_le_iff_le_add'.mpr r.left
    have v := r.initial_price (v := 353/512) (by norm_num [Level.third]) (by linarith)
    have p : 5.25 < rightLim s b-rightLim s a :=
        z.projection.initial _ _ _ w.earlier (r.entry h w.prior.earlier br sp x mom v)
    have i := third_narrow w r m z h l p
    have j := r.smooth_moments z.projection.sharp r.region.1 i.ruling (by norm_num) (by norm_num)
    have e := r.growth i.ruling (v := 92/512) (by norm_num) (by linarith)
        (by norm_num [Level.third])
    obtain ⟨offset,early,late⟩ := z.projection.final _ _ _ w.earlier
        (r.entry h w.prior.earlier br p i.width.le j e)
    have all : b-rightLim s a ∈ Ioo (2.5:ℝ) 4.75 ∧ 5.5 < rightLim s b-rightLim s a := by
        rcases le_total b 23 with k|k
        · have u : b-rightLim s a ∈ Ioo (2.6875:ℝ) 4.375 := (early k).length
          exact ⟨⟨by linarith only [u.1],by linarith only [u.2]⟩,
              lt_trans (by norm_num : (5.5:ℝ) < 5.75) (early k).spacing⟩
        · exact ⟨(late k).length,(late k).spacing⟩
    obtain ⟨len,d⟩ := all
    have span : b-a ∈ Ioo (5:ℝ) 8.9375 :=
        ⟨by linarith only [len.1,y.1],by linarith only [len.2,y.2]⟩
    have region : b ∈ Ioo (15.125:ℝ) 30.1875 := by
        constructor
        · by_cases k : b ≤ 23
          · have a₁ : 2.6875 < b-rightLim s a := (early k).length.1
            linarith only [a₁,y.1,w.range.1]
          · linarith
        · linarith only [span.2,w.range.2]
    have pr := r.pressure w.prior h z.last l i.width.le d.le i.width.le (by norm_num)
    have band := pr.complete m span.2.le i.ruling z.finish
        (show (0.0405:ℝ)*8.9375 < 0.362 by norm_num)
    refine ⟨b,w,r,span,region,offset,d,len,band,by linarith only [d,band.width],?_⟩
    intro k
    have dk : 5.75 < rightLim s b-rightLim s a := (early k).spacing
    have cost : envelope s g b < 0.78 := by
        rw [← price_eq w.facing r.lt (rightLim s a)]
        exact (early k).price
    exact ⟨r.facing,Level.valid_early,⟨region.1.le,k⟩,offset,
        show 5.388 < _ by linarith only [dk,band.width],(early k).risk,cost⟩

end

end Witsenhausen.Anchor
