import AnchorTermination

/-! The fourth retained band in the last two passes, including the
31.5 cutoff and the previously narrowed lower bound on its length. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Layer Pass

variable {p : Policy} {g : Pass} {d : Cuts} {e : Extended} {l : Bool}

theorem reuse {j : Pass} (a : Covers j d d.w) (k : ¬ j.uses fourth) (r : Bool → ℝ) :
        Covers j d r := by
    intro l y u
    cases y
    · exact a l central u
    · exact a l Layer.first u
    · exact a l second u
    · exact a l third u
    exact (k u).elim

namespace Panel

variable (h : Panel p g e.toCuts e.r)

include h

theorem late_run (w : FourBands p e) (m : Regular p) (f : FloorCells)
        (q : extended g = true) (v : g = late₂ → Refined e) (l : Bool) :
        Run p g fourth l true (e.w l) (e.r l) := by
    have j := w.fourth l
    have z := m.facing l
    have s := w.domain.fourth l
    have a : e.r l ≤ e.y l := (min_le_left _ _).trans (min_le_left _ _)
    have u : Ramp (enc p l) (e.w l) (e.r l) 0.04081 :=
        crop j.band z.response.monotone (by linarith only [s.1]) a
    have k : 0.04081*(e.r l-e.w l) ≤ 0.347 := by linarith only [late_width,s.2]
    have t : before p l (e.r l) - after p l (e.w l) ≤ 0.347 := u.width.trans k
    refine ⟨⟨?_,rfl,fun a x o => h.earlier a x l fourth o⟩,⟨_,u,k.trans (by norm_num)⟩,?_,?_,?_⟩
    · rw [bounds,if_pos q]
      exact ⟨w.initial.starting.w l,w.domain.r l,s,fun o => ⟨(v o).r l,(v o).span l⟩⟩
    · linarith only [t,j.offset.2]
    · change e.r l - after p l (e.w l) ≤ 9.984375
      linarith only [s.2,j.offset.1]
    intro _ i
    have d : e.r l = min (e.y l) (e.w l+8.5) :=
        (min_choice _ _).resolve_right (fun c => i ⟨q,c⟩)
    exact cropped_cost z f (y := e.y l)
        (sub_pos.mp ((by norm_num : (0:ℝ) < 5.344).trans j.y_gap))
        d j.offset.2.le t (by norm_num) terminal_charges.2

theorem at_late (w : FourBands p e) (m : Regular p) (z : RatioCells) (l : Bool) :
        matched (enc p l) (e.u l) (e.w l) (e.r l) := by
    have u := h.initial.starting
    have j := h.initial.exterior l
    have t := w.domain.fourth l
    have i := (w.prior.late_input l).1
    have k : mass (e.u l) (e.w l) ≤ 4247*mass (e.w l) (e.r l) :=
        ratio_endpoint (by norm_num) i.2 (w.domain.third l).2 t.1 z.cuts.late
    exact z.compare (m.facing l) (by linarith only [(u.u l).1])
        (by linarith only [(u.third l).1]) j.w_band.width_lt.le
        ((by norm_num : (5.125:ℝ) ≤ 5.138).trans j.w_gap.le)
        ((w.fourth l).risk_lt.trans (by norm_num)) (z.retain_late i.1 t.1)
        (by linarith only [k,mass_nonneg (e.w l) (e.r l)])

theorem late {D : CGrid.Table} (w : FourBands p e) (q : extended g = true)
        (v : g = late₂ → Refined e) (m : Regular p) (a : CenterCells D)
        (b : ExteriorCells) (z : RatioCells) : Wings p g e.toCuts e.r := by
    intro l
    have y : BandFacts p e.toCuts l := third_at a b m h.initial l
    have t : ends g (e.w l) false third := by rw [ends,if_pos q]
    exact ⟨false,h.one m l,h.two y,h.three y a.floor t (fun _ => (w.domain.third l).2),
        h.atV z.cuts l,h.atU y z,by simp,
        fun _ => ⟨e.r l,h.late_run w m a.floor q v l,h.at_late w m z l,fun _ => rfl⟩⟩

end Panel

theorem late_coarse (w : FourBands p e) : Panel p late₁ e.toCuts e.r := by
    refine ⟨w.initial,middle_start w.middle,?_⟩
    intro j u
    rcases u with rfl|rfl
    · exact reuse w.prior.coarse (not_late rfl) _
    exact reuse w.prior.fine (not_late rfl) _

theorem late_fine (w : FourBands p e) (f : Refined e) : Panel p late₂ e.toCuts e.r := by
    refine ⟨w.initial,middle_start w.middle,?_⟩
    intro j u
    rcases u with rfl|rfl|rfl
    · exact reuse w.prior.coarse (not_late rfl) _
    · exact reuse w.prior.fine (not_late rfl) _
    exact f.first

end Shape

end

end Witsenhausen.Anchor
