import AnchorCalTracks

/-! The fourth cropped band uses its new mass. The rank search
provides a shorter band, so the guard at W is applied again. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {p : Policy} {e : Extended} {l : Bool} {D : CGrid.Table}

structure Sites (p : Policy) (e : Extended) (l : Bool) : Prop where
    middle : Track (enc p l) (-e.t (!l)) (e.t l)
    first : Track (enc p l) (e.t l) (e.v l)
    second : Track (enc p l) (e.v l) (e.u l)
    third : Track (enc p l) (e.u l) (e.w l)
    fourth : Track (enc p l) (e.w l) (e.moving l)
    atT : Meet (enc p l) (-e.t (!l)) (e.t l) (e.v l)
    atV : Meet (enc p l) (e.t l) (e.v l) (e.u l)
    atU : Meet (enc p l) (e.v l) (e.u l) (e.w l)
    atW : Meet (enc p l) (e.u l) (e.w l) (e.moving l)

theorem sites (a : CenterCells D) (b : ExteriorCells) (z : RatioCells)
        (r : Regular p) (j : Ranked p e) (l : Bool) : Sites p e l := by
    have f := r.facing l
    have m := f.response.monotone
    have g := j.initial.exterior l
    have k := j.fourth l
    have v := j.moving
    have u := j.box l
    have w := third_at a b r j.initial l
    have panel := late_coarse j.toFourBands
    have mid : Track (enc p l) (-e.t (!l)) (e.t l) ∧
            before p l (e.t l) - after p l (-e.t (!l)) ≤ 0.294 := by
        have t := j.middle.band
        have h := full_track t r.ordered (by norm_num)
        cases l
        · exact ⟨h,t.width_lt.le⟩
        have n := h.mirror (r.facing false)
        rw [neg_neg] at n
        refine ⟨n,?_⟩
        rw [left_trace r,right_trace r,Bool.not_true,neg_neg,neg_sub_neg]
        exact t.width_lt.le
    have y : e.w l < e.moving l := by linarith only [(v.span l).1]
    have o : e.moving l ≤ e.y l := min_le_left _ _
    have q : before p l (e.moving l) - after p l (e.w l) ≤ 0.362 :=
        (crop k.band m y o).width.trans (v.width l).le
    have sa : before p l (e.v l) - after p l (e.t l) ≤ 0.362 :=
        g.v_band.width_lt.le.trans (by norm_num)
    have sb : before p l (e.u l) - after p l (e.v l) ≤ 0.362 :=
        g.u_band.width_lt.le.trans (by norm_num)
    have sc := g.w_band.width_lt.le
    refine ⟨mid.1,full_track g.v_band m (by norm_num),full_track g.u_band m (by norm_num),
        full_track g.w_band m (by norm_num),section_of_band k.band m y o
        (q.trans (by norm_num)),?_,?_,?_,?_⟩
    · have h := j.middle.sides (!l)
      have c : 5 ≤ e.t l - -e.t (!l) := by
          cases l <;> simp only [Bool.not_true,Bool.not_false] <;> linarith only [u.center.1]
      have t := z.cuts.near (neg_le_neg h.2) (by linarith only [h.1]) c
      have t' := z.cuts.near (by linarith only [u.t.1]) (by linarith only [u.t.2])
          (show 5 ≤ e.v l-e.t l by linarith only [u.first.1])
      refine meet (central_match t t' (j.initial.center.incident l).jump_gap.1.le)
          mid.1.ordered g.v_band.ordered (mid.2.trans (by norm_num)) sa ?_
      change before p l (e.v l) - after p l (-e.t (!l)) ≤ 10
      obtain ⟨h₁,h₂⟩ := at_t j.initial r l
      linarith only [h₁,h₂,sa,mid.2]
    · refine meet (panel.atV z.cuts l) g.v_band.ordered g.u_band.ordered sa sb ?_
      have i : after p l (e.v l) - e.v l < 4 := w.entry.offset.2
      have t : e.v l-after p l (e.t l) ≤ 4.984375 := (panel.one r l).exit
      change before p l (e.u l)-after p l (e.t l) ≤ 10
      linarith only [i,sb,t]
    · refine meet (panel.atU w z) g.u_band.ordered g.w_band.ordered sb sc ?_
      have i : after p l (e.u l) - e.u l < 4.1875 := w.entry.enter.offset.2
      have t : e.u l-after p l (e.v l) ≤ 4.984375 := (panel.two w).exit
      change before p l (e.w l)-after p l (e.v l) ≤ 10
      linarith only [i,sc,t]
    have h : 4 ≤ e.moving l-e.w l := by linarith only [(v.span l).1]
    have i : mass (e.u l) (e.w l) ≤ 4247*mass (e.w l) (e.moving l) :=
        ratio_endpoint (by norm_num) (by linarith only [u.w.2])
            (by linarith only [u.third.2]) h z.cuts.late
    have t := z.compare f (by linarith only [u.u.1]) (by linarith only [u.third.1]) sc
        ((by norm_num : (5.125:ℝ) ≤ 5.138).trans g.w_gap.le)
        (k.risk_lt.trans (by norm_num)) (z.retain_late (by linarith only [u.w.1]) h)
        (by linarith only [i,mass_nonneg (e.w l) (e.moving l)])
    refine meet t g.w_band.ordered y sc q ?_
    have d : e.w l-after p l (e.u l) < 4.75 := w.length.2
    change before p l (e.moving l)-after p l (e.u l) ≤ 10
    linarith only [d,k.offset.2,q]

def WideMass : Prop := mass 24.14714 32.221 ≤ 15000*mass 32.221 39.125

variable {q : Six}

theorem outer_sites (r : Regular p) (j : Located p q) (k : WideMass) (z : MassCells)
        (l : Bool) (x : ℝ) (lo : 39.125 ≤ x) (hi : x ≤ q.h l) :
        Track (enc p l) (q.y l) x ∧ Meet (enc p l) (q.w l) (q.y l) x true := by
    have w := j.terminal.fifth j.ranked l
    have v := j.step l
    have m := r.ordered_side l
    have u := (j.ranked.fourth l).band
    have d : before p l x - after p l (q.y l) ≤ 0.412 :=
        by
            linarith only [show before p l x ≤ before p l (q.h l) from m.leftLim hi,
                v.band.width_lt]
    have i : q.y l < x := (j.fixed l).1.trans_le lo
    refine ⟨section_of_band v.band m i hi d,?_⟩
    change Cloud.Outer.Box _ _ (after p l _) (before p l _) (after p l _) (before p l _)
    refine ⟨u.width_lt.le.trans (by norm_num),d,le_trans (by norm_num) v.jump.le,?_,?_,?_⟩
    · linarith only [d,v.position.2,w.distance.2]
    · exact (mass_mono (j.terminal.w l).1.le (j.terminal.y l).2.le).trans
          (k.trans (mul_le_mul_of_nonneg_left (mass_mono (j.terminal.y l).2.le lo)
              (by norm_num)))
    have t := z.reverse (by linarith only [w.w.1] : 5 ≤ q.w l)
        (by linarith only [w.y.1,w.w.2] : 4 ≤ q.y l-q.w l) x
    linarith only [t,mass_nonneg (q.w l) (q.y l)]

theorem moving_eq (j : Located p q) (l : Bool) : q.moving l = q.y l :=
    min_eq_left ((j.terminal.y l).2.le.trans (by norm_num))

end Cal

end

end Witsenhausen.Anchor
