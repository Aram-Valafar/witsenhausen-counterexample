import AnchorMassRows

/-! Recover the data of the first three exterior bands for any one of
the six meshes, before choosing the terminal rule. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Layer Pass

structure Panel (p : Policy) (g : Pass) (d : Cuts) (r : Bool → ℝ) : Prop where
    initial : Initial p d
    range : ∀ l, d.t l ∈ firstRange g
    earlier : ∀ j, prior g j → Covers j d r

variable {p : Policy} {g : Pass} {d : Cuts} {r : Bool → ℝ} {l e : Bool}

def BandFacts (p : Policy) (d : Cuts) (l : Bool) :=
    ThirdEnd (enc p l) (dec p l) (d.v l) (d.u l) (d.w l)

theorem displacement {s f : ℝ → ℝ} {x : ℝ} (v : Facing s f)
        (k : envelope s f x < 0.73) :
        x-leftLim s x ≤ 4.5 ∧ rightLim s x-x ≤ 4.5 := by
    have t (a : ℝ) (b : Best f x a) : (a-x)^2 ≤ 18.25 := by
        rw [v.response.value_at b,conditional] at k
        linarith only [k,risk_nonneg f a]
    constructor
    · have w := t _ (v.response.left v.moderate x)
      nlinarith only [w,sq_nonneg (x-leftLim s x-4.5)]
    have w := t _ (v.response.right v.moderate x)
    nlinarith only [w,sq_nonneg (rightLim s x-x-4.5)]

theorem at_t (h : Initial p d) (m : Regular p) (l : Bool) :
        d.t l - before p l (d.t l) ≤ 4.5 ∧ after p l (d.t l) - d.t l ≤ 4.5 := by
    have v := m.facing l
    apply displacement v
    rw [v.response.value_at (v.response.right v.moderate _)]
    exact (h.center.incident l).tie_lt.trans (by norm_num)

namespace Panel

variable (h : Panel p g d r)

include h

theorem middle (m : Regular p) (j : Middle p d.toFirst) (o : single g = false) :
        Run p g central false false (-d.t true) (d.t false) := by
    have f : before p false (d.t false) - after p false (-d.t true) < 0.294 := j.band.width_lt
    have k : d.t true + after p false (-d.t true) ≤ 4.5 := by
        have i := (at_t h.initial m true).1
        rw [left_trace m] at i
        change d.t true + rightLim p.signal (-d.t true) ≤ 4.5
        linarith only [i]
    refine ⟨⟨?_,rfl,fun v w u => h.earlier v w false central u⟩,
        ⟨_,whole j.band m.ordered,?_⟩,?_,?_,by simp⟩
    · rw [bounds,neg_neg,sub_neg_eq_add]
      exact ⟨o,h.range true,h.range false,Ioo_subset_Icc_self j.span⟩
    · linarith only [j.span.2]
    · linarith only [k,f]
    change d.t false - after p false (-d.t true) ≤ 4.984375
    linarith only [f,(at_t h.initial m false).1]

theorem one (m : Regular p) (l : Bool) :
        Run p g Layer.first l false (d.t l) (d.v l) := by
    have i := h.initial.exterior l
    have u := h.initial.starting
    have j := h.initial.center.incident l
    have e := i.v_band
    refine ⟨⟨⟨h.range l,u.v l,u.first l⟩,rfl,fun v w q => h.earlier v w l Layer.first q⟩,
        ⟨_,whole e (m.facing l).response.monotone,?_⟩,?_,?_,by simp⟩
    · linarith only [(u.first l).2]
    · linarith only [e.width_lt,(at_t h.initial m l).2]
    change d.v l - after p l (d.t l) ≤ 4.984375
    linarith only [i.first.2,(abs_le.mp j.contact).1,j.position.2]

theorem two (w : BandFacts p d l) : Run p g second l false (d.v l) (d.u l) := by
    have v := w.entry.facing
    have u := h.initial.starting
    have e := (h.initial.exterior l).u_band
    have i : after p l (d.v l) - d.v l < 4 := w.entry.offset.2
    have q : d.u l - before p l (d.u l) ≤ 4.5 :=
        (displacement v (x := d.u l) w.entry.enter.cost_lt).1
    refine ⟨⟨⟨u.v l,u.u l,u.second l⟩,rfl,fun a b c => h.earlier a b l second c⟩,
        ⟨_,whole e v.response.monotone,?_⟩,?_,?_,by simp⟩
    · linarith only [(u.second l).2]
    · linarith only [e.width_lt,i]
    change d.u l - after p l (d.v l) ≤ 4.984375
    linarith only [e.width_lt,q]

theorem three (w : BandFacts p d l) (f : FloorCells) (q : ends g (d.w l) e third)
        (j : extended g = true → d.w l - d.u l ≤ 8.625) :
        Run p g third l e (d.u l) (d.w l) := by
    have v := w.entry.facing
    have u := h.initial.starting
    have x := (h.initial.exterior l).w_band
    have i : after p l (d.u l) - d.u l < 4.1875 := w.entry.enter.offset.2
    have k : d.w l - after p l (d.u l) < 4.75 := w.length.2
    refine ⟨⟨⟨u.u l,u.w l,u.third l,j⟩,q,fun a b c => h.earlier a b l third c⟩,
        ⟨_,whole x v.response.monotone,?_⟩,?_,?_,?_⟩
    · linarith only [(u.third l).2]
    · linarith only [x.width_lt,i]
    · split <;> linarith only [k]
    intro _ _
    exact (v.response.floor v.moderate f (sub_pos.mp ((by norm_num : (0:ℝ) < 5.138).trans
        w.gap))).le

theorem atV (z : MassCells) (l : Bool) :
        matched (enc p l) (d.t l) (d.v l) (d.u l) := by
    have u := h.initial.starting
    exact z.at_v (h.initial.center.outer l) (u.v l).2 (u.first l) (u.second l).1
        ((by norm_num : (5.125:ℝ) ≤ 5.157).trans (h.initial.exterior l).v_gap.le)

theorem atU (w : BandFacts p d l) (z : RatioCells) :
        matched (enc p l) (d.v l) (d.u l) (d.w l) := by
    have u := h.initial.starting
    have k := h.initial.exterior l
    have j : mass (d.v l) (d.u l) ≤ 500*mass (d.u l) (d.w l) :=
        ratio_endpoint (by norm_num) (u.u l).2 (u.second l).2 (u.third l).1 z.cuts.u
    exact z.compare w.entry.facing (u.v l).1
        (by linarith only [(u.second l).1])
        (k.u_band.width_lt.le.trans (by norm_num))
        ((by norm_num : (5.125:ℝ) ≤ 5.168).trans k.u_gap.le)
        w.entry.enter.risk_lt (z.retain (u.u l).1 (u.third l).1)
        (by linarith only [j,mass_nonneg (d.u l) (d.w l)])

theorem left_mass (z : MassCells) : 0.13 ≤ mass (-d.v true) (-d.t true) := by
    rw [mass_flip]
    obtain ⟨i,j⟩ := h.initial.center.outer true
    exact z.near (by linarith only [i]) j (by linarith only [(h.initial.first_span true).1])

theorem right_mass (z : MassCells) : 0.13 ≤ mass (d.t false) (d.v false) := by
    obtain ⟨i,j⟩ := h.initial.center.outer false
    exact z.near (by linarith only [i]) j (by linarith only [(h.initial.first_span false).1])

theorem split (h₁ : single g = true) (m : Regular p) (x : Split d.toFirst)
        {S : Scores} {L : Ledger} (z : Tariffs S L) (c : MassCells)
        (w : Wings p g d r) : Priced S g p d r := by
    have a := h.left_mass c
    rw [x.same,neg_neg] at a
    have e := (h.initial.center.incident false).jump_gap.1
    exact w.split m z h₁ x (central_match a (h.right_mass c) e.le)

theorem double (h₂ : single g = false) (m : Regular p) (x : Middle p d.toFirst)
        {S : Scores} {L : Ledger} (z : Tariffs S L) (c : MassCells)
        (w : Wings p g d r) : Priced S g p d r := by
    have f : 0.13 ≤ mass (-d.t true) (d.t false) :=
        c.near (neg_le_neg (x.sides true).2) (by linarith only [(x.sides true).1])
            (by linarith only [x.span.1])
    have i := (h.initial.center.incident true).jump_gap.1
    rw [gap,right_trace m,left_trace m,neg_sub_neg] at i
    exact w.double m z h₂ (h.middle m x h₂) (central_match (h.left_mass c) f i.le)
        (central_match f (h.right_mass c) (h.initial.center.incident false).jump_gap.1.le)

end Panel
end Shape

end

end Witsenhausen.Anchor
