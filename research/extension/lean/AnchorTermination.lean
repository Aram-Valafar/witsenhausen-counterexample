import AnchorPanel

/-! Both early terminal rules and the later truncation. The shortfall
charge at a cropped endpoint uses the limiting action on its left. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Layer Pass

variable {p : Policy} {g : Pass} {d : Cuts} {l : Bool} {a b y u v k : ℝ}

theorem cropped_cost {s f : ℝ → ℝ} (w : Facing s f) (h : FloorCells)
        (m : Jump s y) (j : b = min y (a+8.5))
        (r : rightLim s a-a ≤ u) (q : leftLim s b-rightLim s a ≤ v)
        (z : 0 ≤ 8.5-u-v) (x : 0.36672788 < (8.5-u-v)^2/25) :
        0.36672788 ≤ envelope s f b := by
    rcases min_choice y (a+8.5) with t|t
    · rw [j,t]
      exact (w.response.floor w.moderate h m).le
    rw [w.response.value_at (w.response.left w.moderate b),conditional]
    have e : 8.5-u-v ≤ b-leftLim s b := by linarith only [r,q,j,t]
    have t₁ := pow_le_pow_left₀ z e 2
    rw [← neg_sq (leftLim s b-b),neg_sub]
    linarith only [t₁,x,risk_nonneg f (leftLim s b)]

theorem not_late (h : extended g = false) : ¬ g.uses fourth := by
    rintro (rfl|rfl) <;> contradiction

theorem prior_pilot (h : extended g = false) (j : Pass) (w : prior g j) : ¬ j.uses fourth := by
    apply not_late
    cases g <;> simp only [prior,extended] at h w <;> first | contradiction | subst j; rfl

namespace Panel

variable (h : Panel p g d d.w)

include h

theorem pilot_run (w : BandFacts p d l) (f : FloorCells) (q : extended g = false)
        (e : d.w l ≤ 23) (i : Early p d l y) :
        Run p g fourth l true (d.w l) (min y (d.w l+8.5)) := by
    let b := min y (d.w l+8.5)
    have j := h.initial.exterior l
    obtain ⟨t,s⟩ := early_terminal i e j.w_cut.1
    change b - d.w l ∈ Icc (5.3125:ℝ) 8.5 at s
    have z := w.entry.facing
    have u : Ramp (enc p l) (d.w l) b 0.04186 :=
        crop i.band z.response.monotone (by linarith only [s.1]) (min_le_left _ _)
    have k : 0.04186*(b-d.w l) ≤ 0.356 := by linarith only [early_width,s.2]
    have v : before p l b - after p l (d.w l) ≤ 0.356 := u.width.trans k
    refine ⟨⟨?_,rfl,fun a x o => (prior_pilot q a x o).elim⟩,⟨_,u,k.trans (by norm_num)⟩,
        ?_,?_,?_⟩
    · rw [bounds,if_neg (by simp [q])]
      exact ⟨⟨j.w_cut.1.le,e⟩,t,s⟩
    · change before p l b - d.w l ≤ 4.984375
      linarith only [v,j.w_offset.2]
    · change b - after p l (d.w l) ≤ 9.984375
      linarith only [j.w_offset.1,s.2]
    intro _ _
    exact cropped_cost z f (y := y)
        (sub_pos.mp ((by norm_num : (0:ℝ) < 4.669).trans i.y_gap))
        rfl j.w_offset.2.le v (by norm_num) terminal_charges.1

theorem at_pilot (w : BandFacts p d l) (z : RatioCells)
        (e : d.w l ≤ 23) (i : Early p d l y) :
        matched (enc p l) (d.u l) (d.w l) (min y (d.w l+8.5)) := by
    let b := min y (d.w l+8.5)
    have j := h.initial.exterior l
    have u := h.initial.starting
    have t : 5.3125 ≤ b-d.w l := (early_terminal i e j.w_cut.1).2.1
    have k : mass (d.u l) (d.w l) ≤ 1200*mass (d.w l) b :=
        ratio_endpoint (by norm_num) e (u.third l).2 t z.cuts.pilot
    change matched (enc p l) (d.u l) (d.w l) b
    exact z.compare w.entry.facing (by linarith only [(u.u l).1])
        (by linarith only [(u.third l).1]) j.w_band.width_lt.le
        ((by norm_num : (5.125:ℝ) ≤ 5.138).trans j.w_gap.le)
        (w.early e).risk_lt (z.retain (by linarith only [(u.w l).1]) (by linarith only [t]))
        (by linarith only [k,mass_nonneg (d.w l) b])

theorem early {D : CGrid.Table} (q : extended g = false)
        (m : Regular p) (a : CenterCells D) (b : ExteriorCells) (z : RatioCells) :
        Wings p g d d.w := by
    intro l
    have w : BandFacts p d l := third_at a b m h.initial l
    have k : extended g = true → d.w l - d.u l ≤ 8.625 := by simp [q]
    by_cases e : d.w l ≤ 23
    · obtain ⟨y,i⟩ := h.initial.fourth l e
      have t : ends g (d.w l) false third := by simp [ends,q,e]
      exact ⟨false,h.one m l,h.two w,h.three w a.floor t k,h.atV z.cuts l,h.atU w z,
          fun _ => not_late q,fun _ => ⟨_,h.pilot_run w a.floor q e i,h.at_pilot w z e i,
              fun o => (not_late q o).elim⟩⟩
    have t : ends g (d.w l) true third := by simp [ends,q,(lt_of_not_ge e).le]
    exact ⟨true,h.one m l,h.two w,h.three w a.floor t k,h.atV z.cuts l,h.atU w z,
        fun _ => not_late q,by simp⟩

end Panel
end Shape

end

end Witsenhausen.Anchor
