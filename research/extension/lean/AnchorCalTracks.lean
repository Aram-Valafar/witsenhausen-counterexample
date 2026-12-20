import AnchorCalQuadratic
import AnchorCertificate

/-! Verification of the actual support geometry. Each side is tested in
outward coordinates before the negative side is reversed. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {p : Policy} {s g : ℝ → ℝ} {a b c k d : ℝ} {l last : Bool}

structure Track (s : ℝ → ℝ) (a b : ℝ) : Prop where
    ordered : a < b
    mono : Monotone s
    smooth : ∀ x ∈ Ioo a b, ContinuousAt s x
    width : leftLim s b - rightLim s a ≤ 0.412

theorem section_of_band (h : Band p l a b k d) (m : Monotone (enc p l)) (e : a < c)
        (u : c ≤ b) (w : before p l c - after p l a ≤ 0.412) : Track (enc p l) a c := by
    refine ⟨e,m,?_,w⟩
    intro x hx
    obtain ⟨_,_,v⟩ := h.smooth x ⟨hx.1,hx.2.trans_le u⟩
    exact v.continuousAt

theorem full_track (h : Band p l a b k d) (m : Monotone (enc p l)) (v : d ≤ 0.412) :
        Track (enc p l) a b :=
    section_of_band h m h.ordered le_rfl (h.width_lt.le.trans v)

theorem Track.mirror (h : Track s a b) (m : Facing s g) :
        Track (reflect s) (-b) (-a) := by
    refine ⟨neg_lt_neg h.ordered,(m.response.reflected m.moderate).monotone,?_,?_⟩
    · intro x hx
      have e := h.smooth (-x) ⟨by linarith [hx.2],by linarith [hx.1]⟩
      exact (e.comp continuousAt_id.neg).neg
    rw [reflected_left m.response m.moderate,reflected_right m.response m.moderate,neg_sub_neg]
    exact h.width

theorem Track.back (h : Track (enc p true) a b) (r : Regular p) :
        Track p.signal (-b) (-a) := by
    simpa [enc,turn,show reflect (reflect p.signal) = p.signal by ext; simp [reflect]]
        using h.mirror (r.facing true)

theorem Track.live {I : Interval} (h : Track s I.c I.e) :
        I.Live s (rightLim s I.c) (leftLim s I.e) := by
    refine ⟨h.ordered,⟨h.mono.measurable.comp (Q_cont h.ordered).measurable,?_,?_⟩,h.width⟩
    · intro t ht
      have j := Q_interior h.ordered ht
      exact ⟨h.mono.rightLim_le j.1,h.mono.le_leftLim j.2⟩
    intro t ht
    exact (h.smooth _ (Q_interior h.ordered ht)).comp (Q_cont h.ordered).continuousAt

def Meet (s : ℝ → ℝ) (a b c : ℝ) (last : Bool := false) :=
    Range last (mass a b) (mass b c) (rightLim s a) (leftLim s b) (rightLim s b) (leftLim s c)

theorem meet (f : matched s a b c) (x : a < b) (y : b < c)
        (u : leftLim s b-rightLim s a ≤ 0.362) (v : leftLim s c-rightLim s b ≤ 0.362)
        (w : leftLim s c-rightLim s a ≤ 10) : Meet s a b c := by
    obtain ⟨t,d,h⟩ := f
    have k := t.valid.2.1
    exact Grade.rates (t := t) ⟨h.1.trans (mul_le_mul_of_nonneg_right k (source_Ioo y).le),
        h.2.trans (mul_le_mul_of_nonneg_right k (source_Ioo x).le)⟩
        (source_Ioo x) (source_Ioo y) u v d w

theorem Meet.back (h : Meet (enc p true) a b c last) (r : Regular p) :
        Meet p.signal (-c) (-b) (-a) last := by
    change Range last _ _ (after p true _) (before p true _) (after p true _) (before p true _) at h
    rw [right_trace r,left_trace r,right_trace r,left_trace r] at h
    rw [Meet,mass_flip,mass_flip]
    cases last
    · change Cloud.Rates .. at h ⊢
      have k := h.toZone.reverse
      simp only [neg_neg] at k
      exact ⟨k,h.large8,h.small8⟩
    change Cloud.Outer.Box .. at h ⊢
    obtain ⟨x,y,i,j,e,f⟩ := h
    simp only [neg_sub_neg] at x y i j
    exact ⟨y,x,i,j,f,e⟩

end Cal

end

end Witsenhausen.Anchor
