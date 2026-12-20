import AnchorSwitch

/-! Counting the discontinuities on the closed interval. The cases where an
outer switch is exactly at −5 or 5 remain in the two-switch case. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open CGrid Tariff

variable {p : Policy} {a b c x y t : ℝ} {D : CGrid.Table}

structure Double (p : Policy) (d : First) : Prop where
    window : Window p d
    incident : ∀ l, Incident p l (d.t l) (d.c l)
    sides : ∀ l, d.t l ∈ Ioc (0:ℝ) 5
    span : d.t false + d.t true ∈ Ioo (5.4:ℝ) 7.5
    width : before p false (d.t false) - after p false (-d.t true) < 1

def Classified (p : Policy) : Prop :=
    (∃ d, Window p d ∧ (∀ l, Incident p l (d.t l) (d.c l)) ∧ Split d) ∨
    ∃ d, Double p d

theorem single_window (w : Connection p a b t) (s : |t| < 2.5)
        (j : ∀ u ∈ Icc (-5:ℝ) 5, Jump p.signal u ↔ u = t) : Classified p := by
    let d : First := ⟨fun l => if l then -t else t, fun l => if l then -a else b⟩
    refine Or.inl ⟨d,?_,?_,rfl,s⟩
    · intro u hu
      simp only [d,if_true,Bool.false_eq_true,if_false,neg_neg,or_self]
      exact j u hu
    · rintro (_|_)
      · exact w.incidentR
      · exact w.incidentL

theorem no_middle (z : Candidate D p) (n : PairCells) (f : IncidentCells)
        (e : ¬∃ t ∈ Ioo (-2.5:ℝ) 2.5, Retained p.receiver t) : Classified p := by
    have l := (compact_centers z.regular.moderate).inter_right
        (isClosed_Iic (a := (-2.5:ℝ)))
    obtain ⟨u,hu,pu⟩ := z.has_left
    obtain ⟨a,⟨ha,la⟩,maxa⟩ := l.exists_isGreatest ⟨u,hu,pu⟩
    have a₁ : a ≤ -2.5 := la
    obtain ⟨v,hv,pv⟩ := z.has_right
    obtain ⟨b,hb,adj⟩ := successor z.regular.moderate z.floor ha ⟨v,hv,by linarith⟩
    have b₁ : -2.5 < b := lt_of_not_ge fun h => adj.1.not_ge (maxa ⟨hb,h⟩)
    have b₂ : 2.5 ≤ b := le_of_not_gt fun h => e ⟨b,⟨b₁,h⟩,hb⟩
    obtain ⟨t,w⟩ := z.connect n f ha hb adj (by linarith) b₁
    have pt := w.times.left
    have qt := w.times.right
    apply single_window w (abs_lt.mpr ⟨by linarith [qt.2],by linarith [pt.2]⟩)
    intro x hx
    rcases lt_or_ge x a with y|y
    · exact iff_of_false (w.no_left z.floor z.regular a₁ hx.1 y) (by linarith [pt.1])
    rcases lt_or_ge b x with v|v
    · exact iff_of_false (w.no_right z.floor z.regular b₂ hx.2 v) (by linarith [qt.1])
    exact w.unique _ ⟨y,v⟩

theorem full_window (z : Candidate D p) (u : Connection p a b x) (v : Connection p b c y)
        (l : a ≤ -2.5) (r : 2.5 ≤ c) :
        ∀ t ∈ Icc (-5:ℝ) 5, Jump p.signal t ↔ t = x ∨ t = y := by
    intro t ht
    have ax := u.times.left.1
    have bx := u.times.right.1
    have by' := v.times.left.1
    have cy := v.times.right.1
    rcases lt_or_ge t a with k|k
    · exact iff_of_false (u.no_left z.floor z.regular l ht.1 k)
          (by rintro (e|e) <;> linarith)
    rcases lt_or_ge c t with h|h
    · exact iff_of_false (v.no_right z.floor z.regular r ht.2 h)
          (by rintro (e|e) <;> linarith)
    rcases le_total t b with j|j
    · rw [u.unique t ⟨k,j⟩,or_iff_left (by linarith : t ≠ y)]
    · rw [v.unique t ⟨j,h⟩,or_iff_right (by linarith : t ≠ x)]

theorem centered_width (r : Regular p) (u : Connection p a b x) (v : Connection p b c y) :
        leftLim p.signal y - rightLim p.signal x < 1 := by
    have h : |rightLim p.signal x-b| ≤ 0.12*(b-x) := u.incidentR.contact
    have k := v.incidentL.contact
    rw [show after p true (-y) = -leftLim p.signal y from
        reflected_right r.response r.moderate y] at k
    linarith [(abs_le.mp h).1,(abs_le.mp k).1,u.times.right.2,v.times.left.2]

theorem middle_center (z : Candidate D p) (n : PairCells) (f : IncidentCells)
        (hb : b ∈ Ioo (-2.5:ℝ) 2.5) (w : Retained p.receiver b) : Classified p := by
    obtain ⟨l,hl,pl⟩ := z.has_left
    obtain ⟨r,hr,pr⟩ := z.has_right
    obtain ⟨a,ha,e⟩ := predecessor z.regular.moderate z.floor w ⟨l,hl,pl.trans_lt hb.1⟩
    obtain ⟨c,hc,j⟩ := successor z.regular.moderate z.floor w ⟨r,hr,hb.2.trans_le pr⟩
    obtain ⟨x,u⟩ := z.connect n f ha w e (e.1.trans hb.2) hb.1
    obtain ⟨y,v⟩ := z.connect n f w hc j hb.2 (hb.1.trans j.1)
    have la : a ≤ -2.5 := by linarith [u.pair.length.1,hb.2]
    have lc : 2.5 ≤ c := by linarith [v.pair.length.1,hb.1]
    have zeroL : x < 0 := by linarith [u.times.right.1,hb.2]
    have zeroR : 0 < y := by linarith [v.times.left.1,hb.1]
    have win := full_window z u v la lc
    have l₁ := u.times.innerR
    have r₁ := v.times.innerL
    rcases lt_or_ge x (-5) with k|k
    · have l₂ : b ≤ -1.25 := by
          by_contra! e
          linarith [l₁ ⟨by linarith [hb.2],by linarith⟩]
      have bnd := r₁ ⟨hb.1,by linarith⟩
      apply single_window v (abs_lt.mpr ⟨by linarith,by linarith⟩)
      intro t ht
      rw [win _ ht,or_iff_right (by linarith [ht.1] : t ≠ x)]
    rcases lt_or_ge 5 y with h|h
    · have r₂ : 1.25 ≤ b := by
          by_contra! e
          linarith [r₁ ⟨hb.1,e⟩]
      have bnd := l₁ ⟨by linarith [hb.2],by linarith⟩
      apply single_window u (abs_lt.mpr ⟨by linarith,by linarith⟩)
      intro t ht
      rw [win _ ht,or_iff_left (by linarith [ht.2] : t ≠ y)]
    have upper : y-x < 7.5 := by
        rcases lt_or_ge b (-1.25) with e|e
        · linarith [r₁ ⟨hb.1,by linarith⟩]
        rcases e.eq_or_lt with e|e
        · linarith [r₁ ⟨hb.1,by linarith⟩]
        have l₂ := l₁ ⟨by linarith [hb.2],by linarith⟩
        rcases lt_or_ge b 1.25 with i|i
        · linarith [r₁ ⟨hb.1,i⟩]
        · linarith
    let d : First := ⟨fun l => if l then -x else y, fun l => if l then -a else c⟩
    refine Or.inr ⟨d,?_,?_,?_,?_,?_⟩
    · intro t ht
      simpa only [d,if_true,Bool.false_eq_true,if_false,neg_neg] using win t ht
    · rintro (_|_)
      · exact v.incidentR
      · exact u.incidentL
    · rintro (_|_)
      · exact ⟨zeroR,h⟩
      · exact ⟨neg_pos.mpr zeroL,by change -x ≤ 5; linarith⟩
    · change y + -x ∈ _
      exact ⟨by linarith [u.times.right.1,v.times.left.1], by linarith⟩
    · change leftLim p.signal y - rightLim p.signal (- -x) < _
      rw [neg_neg]
      exact centered_width z.regular u v

theorem classify (z : Candidate D p) (n : PairCells) (f : IncidentCells) : Classified p := by
    by_cases h : ∃ t ∈ Ioo (-2.5:ℝ) 2.5, Retained p.receiver t
    · obtain ⟨t,ht,w⟩ := h
      exact middle_center z n f ht w
    · exact no_middle z n f h

end

end Witsenhausen.Anchor
