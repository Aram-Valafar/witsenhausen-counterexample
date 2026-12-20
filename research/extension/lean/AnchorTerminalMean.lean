import AnchorTerminalBand

/-! The mean term in the retained profile controls the actual terminal
cloud on either side, including its reflection. Convert it into a bound
on the right trace using the source mean on a truncated positive ray. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal.Board

variable {n : ℕ} {P : Board n} {s : ℝ → ℝ} {L R : Vec (n+1)} {E : ℝ}

theorem Live.mean_debit (h : P.Live s L R) (v : P.Plan E) (i : Fin (n+1)) :
        0.0019*(h.pop i).mass*((h.pop i).center-avg (P.tile i).P.signal)^2 ≤
            P.profileCost s := by
    have t := endpoint_eq h v i
    rw [endpoint] at t
    refine le_trans ?_ (h.single v i)
    rw [profile_eq]
    have b := variance_pos ((h.band i).small (v.nominal i))
    linarith only [t,mul_nonneg (h.band i).pos.le b]

theorem Live.tail_debit (h : P.Live s L R) (v : P.Plan E) (l : Bool) :
        0.0019*(h.tailPop l).mass*((h.tailPop l).center-P.target l)^2 ≤
            P.profileCost s := by
    cases l
    · exact h.mean_debit v (Fin.last n)
    simp only [tailPop,target,if_true,Cloud.mass_mirror,Cloud.center_mirror,neg_sub_neg]
    rw [sub_sq_comm]
    exact h.mean_debit v 0

end Cal.Board

namespace TerminalGrid

open Cal

variable {p : Policy} {e : Extended} {S : Samples}

theorem locateW (n : ShortCells) (v : narrowed e) (h : |midpoint e.toFirst| < 0.004047)
        (l : Bool) : e.w l ∈ Ioo (24.14714:ℝ) 24.19053 := by
    have o : |e.w l - (Nine.atPhase (midpoint e.toFirst)).edge l 3| < 0.017071 := v l 3
    obtain ⟨u,w⟩ := n.cut _ h l
    obtain ⟨a,b⟩ := abs_lt.mp o
    exact ⟨by linarith only [u,a],by linarith only [w,b]⟩

theorem action (z : Inputs S) (n : ShortCells) (r : Regular p) (j : Ranked p e)
        (g : (early e).Geometry p.signal)
        (h : |midpoint e.toFirst| < 0.004047)
        (x : (early e).profileCost p.signal < earlyGap)
        (l : Bool) (w : e.w l ∈ Ioo (24.14714:ℝ) 24.19053)
        (y : e.y l ∈ Ioo (31.7788:ℝ) 32.221) :
        after p l (e.w l) ∈ Ioo (27.7473:ℝ) 27.8619 := by
    have v := n.sheet e j.box j.moving
    have d := Board.Live.tail_debit g (Sheet.plan v) l
    rw [prior_eq j l r g] at d
    have o : e.w l < e.moving l := by linarith only [(j.moving.span l).1]
    have t : 6.553e-7 ≤ (prior j l r).mass := by
        rw [prior_mass]
        exact z.refined.trans (Shape.mass_mono w.2.le (le_min y.1.le (by norm_num)))
    have q : |(prior j l r).center - (early e).target l| < 0.031339 := by
        have a := mul_le_mul_of_nonneg_right t (sq_nonneg ((prior j l r).center -
            (early e).target l))
        unfold earlyGap provisional earlyFloor earlySide at x
        apply abs_lt.mpr
        apply abs_lt_of_sq_lt_sq' _ (by norm_num)
        linarith only [x,d,a]
    have m := r.ordered_side l
    have u : 0 < e.w l := by linarith only [w.1]
    have k := Shape.crop (j.fourth l).band m o (min_le_left _ _)
    have b : (prior j l r).center ∈ Icc (after p l (e.w l))
            (after p l (e.w l)+0.04081*(25/e.w l)) := ramp_mean k u
    have a := n.mean e j.moving.shift l
    obtain ⟨c,f⟩ := abs_lt.mp q
    obtain ⟨a₁,a₂⟩ := abs_le.mp a
    have i := div_le_div_of_nonneg_left (by norm_num : (0:ℝ) ≤ 25)
        (by norm_num : (0:ℝ) < 24.14714) w.1.le
    exact ⟨by linarith only [i,c,b.2,a₁,h],by linarith only [f,b.1,a₂,h]⟩

end TerminalGrid

end

end Witsenhausen.Anchor
