import Discharge.ShapeCert.Bellman

/-! Realize the integer envelopes as finite signed-tick lists. Only keys used
by the original edge and cut tests occur in the rows and joint tables. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape

noncomputable section

open scoped Classical

def rowKeys (g : Pass) (t : Tag) : Finset (ℤ × ℤ) :=
    (ticks ×ˢ ticks).filter fun p => ∃ a b, Corner g (t, p) a b

def jointKeys (g : Pass) (t u : Tag) : Finset (ℤ × ℤ × ℤ) :=
    (ticks ×ˢ ticks ×ˢ ticks).filter fun p =>
        ∃ h, Contact g (t, p.1, p.2.1) (u, p.2) h

private def output (l : Bool) (p : ℤ × ℤ) := (outX l p.1 p.2, outY l p.1 p.2)

def keys (g : Pass) (k : Layer) : List (ℤ × ℤ) :=
    (Finset.univ.biUnion fun v : Bool × Bool × Bool =>
        (rowKeys g ⟨k, v.1, v.2.1⟩).image (output v.2.2)).toList

theorem row_mem {g t i j a b} (h : Corner g (t, i, j) a b) : (i, j) ∈ rowKeys g t := by
    refine Finset.mem_filter.mpr ⟨?_, a, b, h⟩
    obtain ⟨ha, ⟨p, hp⟩, ⟨q, hq⟩⟩ := h
    exact Finset.mem_product.mpr ⟨hp ▸ (edge_ticks ha p q).1, hq ▸ (edge_ticks ha p q).2⟩

theorem joint_mem {g t u i j k h} (hc : Contact g (t, i, j) (u, j, k) h) :
        (i, j, k) ∈ jointKeys g t u := by
    refine Finset.mem_filter.mpr ⟨?_, h, hc⟩
    obtain ⟨_, _, _, _, _, ha, hb, _⟩ := hc
    have l := (Finset.mem_product.mp (Finset.mem_filter.mp (row_mem ha)).1).1
    exact Finset.mem_product.mpr ⟨l, (Finset.mem_filter.mp (row_mem hb)).1⟩

namespace Inputs

variable (D : Inputs)

def replay : Replay where
    mesh := rankMesh
    book := D.book
    prices g := ticks.toList.map fun i => (i, D.prices g i)
    rows g t := (rowKeys g t).toList.map fun p => (p, D.entry g (t, p))
    joints g t u := (jointKeys g t u).toList.map fun p =>
        (p, D.joint g (t, p.1, p.2.1) (u, p.2))
    totals := symbolicTotals keys

theorem price_eq (g : Pass) {i : ℤ} (hi : i ∈ ticks) :
        D.replay.ledger.prices g i = D.prices g i := by
    simp only [Replay.ledger, replay, lookup_map_nodup ticks.toList (D.prices g)
        ticks.nodup_toList (Finset.mem_toList.mpr hi), Option.getD_some]

theorem row_eq {g t i j a b} (h : Corner g (t, i, j) a b) :
        D.replay.ledger.row g t i j = D.entry g (t, i, j) := by
    simp only [Replay.ledger, replay, lookup_map_nodup (rowKeys g t).toList
        (fun p => D.entry g (t, p)) (rowKeys g t).nodup_toList
        (Finset.mem_toList.mpr (row_mem h)), Option.getD_some]

theorem joint_eq {g t u i j k h} (hc : Contact g (t, i, j) (u, j, k) h) :
        D.replay.ledger.joint g t u i j k = D.joint g (t, i, j) (u, j, k) := by
    simp only [Replay.ledger, replay, lookup_map_nodup (jointKeys g t u).toList
        (fun p => D.joint g (t, p.1, p.2.1) (u, p.2)) (jointKeys g t u).nodup_toList
        (Finset.mem_toList.mpr (joint_mem hc)), Option.getD_some]

theorem localCost {g t i j a b} (h : Corner g (t, i, j) a b) :
        D.replay.ledger.band g t i j + t.due g i j ≤
            D.replay.ledger.ask g t i j + leftBonus g t a + rightBonus g t b := by
    obtain ⟨hi, hj⟩ := Finset.mem_product.mp (Finset.mem_filter.mp (row_mem h)).1
    rw [Ledger.band, D.row_eq h, Ledger.ask, Ledger.lhs, Ledger.rhs, Ledger.bid,
        Ledger.bid, D.price_eq g hi, D.price_eq g hj]
    have r := D.raw_spec g (t, i, j) h
    unfold income net at r
    change units (D.raw g (t, i, j)) + _ ≤ unary rankMesh _ _ _ _ + _ + _
    linarith only [r]

theorem origin {g t i j a b} (h : Corner g (t, i, j) a b) (hl : t.atLeft = true) :
        (D.replay.ledger.row g t i j).front ≤ 0 := by
    rw [D.row_eq h]
    simpa only [entry, initial, Bool.false_eq_true, if_false, hl, if_true]
        using D.label_initial g false (t, i, j)

theorem finish {g t i j a b} (h : Corner g (t, i, j) a b) (hr : t.atRight = true) :
        (D.replay.ledger.row g t i j).back ≤ 0 := by
    rw [D.row_eq h]
    simpa only [entry, initial, if_true, hr] using D.label_initial g true (t, i, j)

theorem cut (cap : ∀ g j, j ∈ ticks → (D.prices g j).bid.capped)
        {g t u i j k h} (hc : Contact g (t, i, j) (u, j, k) h) :
        AtCut D.replay.ledger g t u h i j k := by
    obtain ⟨a, b, c, ha, hb, _⟩ := hc.2.2
    have hj := (Finset.mem_product.mp (Finset.mem_filter.mp (row_mem hb)).1).1
    constructor
    · rw [Ledger.bid, D.price_eq g hj]
      exact cap g j hj
    · rw [Ledger.bid, D.price_eq g hj, Ledger.bond, D.joint_eq hc]
      exact D.joint_spec g (t, i, j) (u, j, k) h hc
    · rw [D.row_eq ha, D.row_eq hb, D.joint_eq hc]
      exact D.forward _ hc
    · rw [D.row_eq ha, D.row_eq hb, D.joint_eq hc]
      exact D.backward _ hc

def Thresholds : Prop :=
    ∀ (g : Pass) (x : Node), (∃ a b, Corner g x a b) → ∀ l,
        l = x.1.neg ∨ x.1.layer = Layer.central → g.uses x.1.layer →
        2 * targetScore g x.1.layer (outX l x.2.1 x.2.2) (outY l x.2.1 x.2.2) ≤
            D.label g false x + D.raw g x + D.label g true x

theorem score (ht : D.Thresholds) {g t i j a b} (h : Corner g (t, i, j) a b) :
        ∀ l, l = t.neg ∨ t.layer = Layer.central → g.uses t.layer →
        ∃ z, D.replay.scores g t.layer (outX l i j) (outY l i j) = some z ∧
            2 * z ≤ (D.replay.ledger.row g t i j).front + (D.replay.ledger.row g t i j).raw +
                (D.replay.ledger.row g t i j).back := by
    apply tile_edge_score_sound (edgeKeys := keys)
    · exact Finset.nodup_toList _
    · intro l _ _
      exact Finset.mem_toList.mpr (Finset.mem_biUnion.mpr ⟨(t.neg, t.last, l),
          Finset.mem_univ _, Finset.mem_image.mpr ⟨(i, j), row_mem h, rfl⟩⟩)
    · intro l hl hu
      rw [D.row_eq h]
      exact ht g (t, i, j) ⟨a, b, h⟩ l hl hu

theorem thresholds_of_ledger (h : LedgerChecks D.replay.scores D.replay.ledger) :
        D.Thresholds := by
    rintro g ⟨t, i, j⟩ ⟨a, b, hc⟩ l hl hu
    have hr := D.row_eq hc
    have hm : (outX l i j, outY l i j) ∈ keys g t.layer :=
        Finset.mem_toList.mpr (Finset.mem_biUnion.mpr ⟨(t.neg, t.last, l),
            Finset.mem_univ _, Finset.mem_image.mpr ⟨(i, j), row_mem hc, rfl⟩⟩)
    have hs : D.replay.scores g t.layer (outX l i j) (outY l i j) =
            some (targetScore g t.layer (outX l i j) (outY l i j)) :=
        symbolicTotals_lookup keys g t.layer (Finset.nodup_toList _) hm
    obtain ⟨ha, ⟨p, hp⟩, ⟨q, hq⟩⟩ := hc
    dsimp only at hp hq
    have hed := h.edge g t a b ha p q
    rw [hp, hq] at hed
    obtain ⟨z, hz, hv⟩ := hed.score l hl hu
    rw [← Option.some.inj (hs.symm.trans hz), hr] at hv
    exact hv

end Inputs
end
end Witsenhausen.Anchor.Discharge.ShapeCert
