import Discharge.ShapeCert
import Discharge.ShapeCert.Trials.Supports
import Discharge.ShapeCert.Trials.QuoteBound
import Discharge.ShapeCert.Trials.BandBox

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape

def Tables : Prop := ∀ g, Nonempty (capture.inputs.Polygons g)

theorem score_of_polygons (hp : Tables)
        (g : Pass) (t : Tag) (a b : ℝ) (ha : t.admits g a b) (i j l : Bool)
        (hl : l = t.neg ∨ t.layer = Layer.central) (hu : g.uses t.layer) :
        let x := (t.X g a).tick i
        let y := (t.Y g b).tick j
        ∃ z, Q.scores g t.layer (outX l x y) (outY l x y) = some z ∧
            2 * z ≤ (Q.ledger.row g t x y).front + (Q.ledger.row g t x y).raw +
                (Q.ledger.row g t x y).back :=
    score_of_thresholds (capture.inputs.thresholds_of_polygons hp) g t a b ha i j l hl hu

theorem ledger_of_polygons (hp : Tables) : LedgerChecks Q.scores Q.ledger :=
    ledger_of_thresholds (capture.inputs.thresholds_of_polygons hp)

end Witsenhausen.Anchor.Discharge.ShapeCert
