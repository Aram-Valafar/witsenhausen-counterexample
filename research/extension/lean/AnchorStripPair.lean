import AnchorStripMovement
import AnchorLaunch

/-! The actual last band and the first open piece of the infinite tail.
Restriction of the past preserves the density bound at the insertion point. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud Cal Shape

structure Pair (s g : ℝ → ℝ) (H l : ℝ) (A : Cloud) : Prop where
    facing : Facing s g
    start : 39 < H
    prior : A.Within l (leftLim s H)
    width : leftLim s H-l ≤ 0.412
    ready : (Past.mk A (survival H) (source_Ioi H)).Ready (leftLim s H) (rightLim s H)
    ramp : Ramp s H (H+5.2) (1/13)
    drift : (strip facing.measurable H).center ≤ rightLim s H+0.055

theorem pair {p : Policy} {a : Chart} (k : Excess.LaunchCells) (r : Regular p)
        (j : Located p a.toSix) (v : Chain p a) (l : Bool)
        (d : 5.2 < a.cut l 1-a.h l) :
        Pair (enc p l) (dec p l) (a.h l) (after p l (a.y l))
            (middlePop (r.ordered_side l).measurable (j.step l).band.ordered) := by
    have b := v.step l 0
    rw [a.start] at b
    have h := (j.step l).band
    have m := r.ordered_side l
    have u := pop_support m h.ordered
    have e := h.width_lt
    have t := b.jump
    refine ⟨r.facing l,b.start,u,e.le,⟨u.bound.mono (fun _ hx => hx.2),t,?_,?_⟩,
        crop b.branch m (ordered _) (by linarith only [d]),?_⟩
    · have o := k.mass _ _ (j.terminal.fifth j.ranked l).y (j.outer l).1
      refine o.trans ?_
      change Shape.mass (a.y l) (a.h l) ≤ (middlePop m.measurable h.ordered).μ.real
          (Icc (before p l (a.h l)-gap p l (a.h l)/5) (before p l (a.h l)))
      unfold Shape.mass middlePop population
      simp only [Measure.real,Measure.map_apply m.measurable measurableSet_Icc,
          Measure.restrict_apply (m.measurable measurableSet_Icc)]
      apply ENNReal.toReal_mono (measure_ne_top _ _)
      refine measure_mono fun x hx => ⟨⟨?_,m.le_leftLim hx.2⟩,hx⟩
      exact le_trans (b := after p l (a.y l)) (by linarith only [e,t]) (m.rightLim_le hx.1)
    · change (middlePop m.measurable h.ordered).den (after p l (a.h l)-1.8) ≤ _
      rw [population_den]
      have z := Excess.old_piece m.measurable (a.y l) (a.h l) (after p l (a.h l)-1.8)
      rw [population_den] at z
      exact z.trans b.density
    · rw [strip,center_eq,← mean_eq (p := p) (l := l) (ordered _)]
      exact (chain_mean v r l).2

namespace Pair

variable {s g : ℝ → ℝ} {H l : ℝ} {A : Cloud} (j : Pair s g H l A)

abbrev fresh := strip j.facing.measurable H
abbrev distance := j.fresh.center-A.center

theorem bounds : j.fresh.Within (rightLim s H) (leftLim s (H+5.2)) :=
    pop_support j.ramp.mono j.ramp.order

theorem distance_ge : 6 ≤ j.distance :=
    j.ready.gap.trans (sub_le_sub j.bounds.center.1 j.prior.center.2)

include j in
theorem order : leftLim s H ≤ rightLim s H := by linarith only [j.ready.gap]

theorem pay {η ρ R : ℝ} (t : ∀ x u : ℝ, ρ*x^2 ≤ (u-x)^2/25+η*u^2)
        (d : R + η*j.fresh.variance ≤ increment A j.fresh
            (show 0 < survival H from source_Ioi H)) :
        survival H * (fraction H * ((j.fresh.center-mean H)^2/25 + ρ*variance H + R)) ≤
            fringe s g H A :=
    combine j.facing j.prior j.order t d

theorem alone {R : ℝ} (d : R ≤ increment A j.fresh
        (show 0 < survival H from source_Ioi H)) :
        survival H * (fraction H * ((j.fresh.center-mean H)^2/25 + R)) ≤ fringe s g H A := by
    simpa only [zero_mul,add_zero] using j.pay (η := 0) (ρ := 0) (R := R)
        (fun _ _ => by simp only [zero_mul,add_zero]; positivity) (by simpa using d)

end Pair
end StripPrice

end

end Witsenhausen.Anchor
