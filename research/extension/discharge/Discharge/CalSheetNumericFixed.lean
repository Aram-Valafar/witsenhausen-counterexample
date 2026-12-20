import Discharge.CalSheetNumeric
import Discharge.CalLinksFixed

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Fixed

open Cal Tabulate

set_option maxRecDepth 48000
set_option maxHeartbeats 800000000
set_option Elab.async false

noncomputable section

def fixedAt (i : Fin 24) := fixedScheme.frame i

run_cmd Receipt.emit (d := 12) (n := 10) fixedAt ``fixedAt

theorem verified : Reflection.Half 12 fixedScheme id receipts :=
    ⟨recorded,by decide +kernel⟩

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Fixed

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric

open Cal

theorem fixed_numeric :
        ∀ q, fixedZone q →
            Numeric (fixedBoard q) fixedWeights (fixedDelta q) 9 false 2e-12
                (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2) 0 :=
    fixed_of_records Fixed.verified fun q h j =>
        ⟨CalLinksFixed.fixed_avgA q h j,CalLinksFixed.fixed_avgB q h j⟩

end Witsenhausen.Anchor.Discharge.CalSheetNumeric
