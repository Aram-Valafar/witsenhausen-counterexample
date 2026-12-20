import Discharge.ShapeCert.Data
import Discharge.ShapeCert.Prices
import Discharge.ShapeCert.Quadrature
import Discharge.LocationSheets

/-! One finite replay for the six passes. The remaining numerical comparison
is stated separately as `capture.inputs.Thresholds`. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape

noncomputable abbrev Q : Replay := capture.inputs.replay

theorem partition_low : ∀ j, Q.ledger.mesh.l j = Shape.rank j.val :=
    rankMesh_partition.low

theorem partition_high : ∀ j, Q.ledger.mesh.r j = Shape.rank (j.val + 1) :=
    rankMesh_partition.high

theorem trials : Q.ledger.book.Checked := capture.trials

theorem localCost (g : Pass) (t : Tag) (a b : ℝ) (ha : t.admits g a b)
        (i j : Bool) :
        Q.ledger.band g t ((t.X g a).tick i) ((t.Y g b).tick j) +
            t.due g ((t.X g a).tick i) ((t.Y g b).tick j) ≤
        Q.ledger.ask g t ((t.X g a).tick i) ((t.Y g b).tick j) +
            leftBonus g t a + rightBonus g t b :=
    capture.inputs.localCost (a := a) (b := b) ⟨ha, ⟨i, rfl⟩, ⟨j, rfl⟩⟩

theorem origin (g : Pass) (t : Tag) (a b : ℝ) (ha : t.admits g a b)
        (i j : Bool) (ht : t.atLeft = true) :
        (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).front ≤ 0 :=
    capture.inputs.origin (a := a) (b := b) ⟨ha, ⟨i, rfl⟩, ⟨j, rfl⟩⟩ ht

theorem finish (g : Pass) (t : Tag) (a b : ℝ) (ha : t.admits g a b)
        (i j : Bool) (ht : t.atRight = true) :
        (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).back ≤ 0 :=
    capture.inputs.finish (a := a) (b := b) ⟨ha, ⟨i, rfl⟩, ⟨j, rfl⟩⟩ ht

private theorem cut (g : Pass) (t u : Tag) (a b c : ℝ) (h : Grade)
        (hn : Neighbors g t u) (ha : t.admits g a b) (hb : u.admits g b c)
        (hr : Grade.Both (mass a b) (mass b c) h.ratio) (i j k : Bool) :
        AtCut Q.ledger g t u h ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k) :=
    capture.inputs.cut (fun _ z _ => capture.price_capped z) (contact_of_cut hn ha hb hr i j k)

theorem capped_left (g : Pass) (t u : Tag) (a b c : ℝ) (h : Grade)
        (hn : Neighbors g t u) (ha : t.admits g a b) (hb : u.admits g b c)
        (hr : Grade.Both (mass a b) (mass b c) h.ratio) (i j k : Bool) (r : Bin) :
        |(Q.ledger.bid g ((t.Y g b).tick j)).left r| ≤ 0.25 :=
    (cut g t u a b c h hn ha hb hr i j k).capped.1 r

theorem capped_right (g : Pass) (t u : Tag) (a b c : ℝ) (h : Grade)
        (hn : Neighbors g t u) (ha : t.admits g a b) (hb : u.admits g b c)
        (hr : Grade.Both (mass a b) (mass b c) h.ratio) (i j k : Bool) (r : Bin) :
        |(Q.ledger.bid g ((t.Y g b).tick j)).right r| ≤ 0.25 :=
    (cut g t u a b c h hn ha hb hr i j k).capped.2 r

theorem support (g : Pass) (t u : Tag) (a b c : ℝ) (h : Grade)
        (hn : Neighbors g t u) (ha : t.admits g a b) (hb : u.admits g b c)
        (hr : Grade.Both (mass a b) (mass b c) h.ratio) (i j k : Bool) :
        Lines Q.ledger.book Q.ledger.mesh.m (Q.ledger.bid g ((t.Y g b).tick j)) h
            (Draw.weight ((t.X g a).tick i) ((t.Y g b).tick j))
            (Draw.weight ((t.Y g b).tick j) ((u.Y g c).tick k))
            (Q.ledger.bond g t u ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k)) :=
    (cut g t u a b c h hn ha hb hr i j k).support

theorem forward (g : Pass) (t u : Tag) (a b c : ℝ) (h : Grade)
        (hn : Neighbors g t u) (ha : t.admits g a b) (hb : u.admits g b c)
        (hr : Grade.Both (mass a b) (mass b c) h.ratio) (i j k : Bool) :
        (Q.ledger.row g u ((t.Y g b).tick j) ((u.Y g c).tick k)).front ≤
            (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).front +
            (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).raw +
            2 * Q.ledger.joint g t u ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k) :=
    (cut g t u a b c h hn ha hb hr i j k).forward

theorem backward (g : Pass) (t u : Tag) (a b c : ℝ) (h : Grade)
        (hn : Neighbors g t u) (ha : t.admits g a b) (hb : u.admits g b c)
        (hr : Grade.Both (mass a b) (mass b c) h.ratio) (i j k : Bool) :
        (Q.ledger.row g t ((t.X g a).tick i) ((t.Y g b).tick j)).back ≤
            2 * Q.ledger.joint g t u ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k) +
            (Q.ledger.row g u ((t.Y g b).tick j) ((u.Y g c).tick k)).raw +
            (Q.ledger.row g u ((t.Y g b).tick j) ((u.Y g c).tick k)).back :=
    (cut g t u a b c h hn ha hb hr i j k).backward

theorem ceilings : Q.ceilings := symbolicTotals_ceilings keys

theorem minimum (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) : g.minimum ≤ v.2 :=
    (ceilings g k v hv).1

theorem left_lo (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) (h : v.2 ≤ ceiling) :
        (g.live k).left.lo ≤ v.1.1 :=
    ((ceilings g k v hv).2 h).1.1

theorem left_hi (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) (h : v.2 ≤ ceiling) :
        v.1.1 ≤ (g.live k).left.hi :=
    ((ceilings g k v hv).2 h).1.2

theorem right_lo (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) (h : v.2 ≤ ceiling) :
        (g.live k).right.lo ≤ v.1.2 :=
    ((ceilings g k v hv).2 h).2.1.1

theorem right_hi (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) (h : v.2 ≤ ceiling) :
        v.1.2 ≤ (g.live k).right.hi :=
    ((ceilings g k v hv).2 h).2.1.2

theorem span_lo (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) (h : v.2 ≤ ceiling) :
        (g.live k).span.lo ≤ v.1.2 - v.1.1 :=
    ((ceilings g k v hv).2 h).2.2.1

theorem span_hi (g : Pass) (k : Layer) (v : (ℤ × ℤ) × ℤ)
        (hv : v ∈ Q.totals g k) (h : v.2 ≤ ceiling) :
        v.1.2 - v.1.1 ≤ (g.live k).span.hi :=
    ((ceilings g k v hv).2 h).2.2.2

theorem score_of_thresholds (hp : capture.inputs.Thresholds)
        (g : Pass) (t : Tag) (a b : ℝ) (ha : t.admits g a b) (i j l : Bool)
        (hl : l = t.neg ∨ t.layer = Layer.central) (hu : g.uses t.layer) :
        let x := (t.X g a).tick i
        let y := (t.Y g b).tick j
        ∃ z, Q.scores g t.layer (outX l x y) (outY l x y) = some z ∧
            2 * z ≤ (Q.ledger.row g t x y).front + (Q.ledger.row g t x y).raw +
                (Q.ledger.row g t x y).back :=
    capture.inputs.score hp (a := a) (b := b) ⟨ha, ⟨i, rfl⟩, ⟨j, rfl⟩⟩ l hl hu

theorem ledger_of_thresholds (hp : capture.inputs.Thresholds) :
        LedgerChecks Q.scores Q.ledger where
    partition := rankMesh_partition
    trials := trials
    edge g t a b ha i j :=
        ⟨localCost g t a b ha i j, origin g t a b ha i j, finish g t a b ha i j,
            score_of_thresholds hp g t a b ha i j⟩
    motion := LocationSheets.ledger_motion
    cut := cut

theorem ledger_iff : LedgerChecks Q.scores Q.ledger ↔ capture.inputs.Thresholds :=
    ⟨capture.inputs.thresholds_of_ledger, ledger_of_thresholds⟩

theorem ledger_of_sheets (s : ∀ g, ∃ c r, capture.inputs.Sheet g c r) :
        LedgerChecks Q.scores Q.ledger :=
    ledger_of_thresholds (capture.inputs.thresholds_of_sheets (fun _ j => capture.price_capped j) s)

end Witsenhausen.Anchor.Discharge.ShapeCert
