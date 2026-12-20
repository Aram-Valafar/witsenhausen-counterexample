import Discharge.ShapeCert.Trials.Packed
import Discharge.ShapeCert.Data

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape

set_option maxRecDepth 16384
set_option maxHeartbeats 5000000

theorem capture_checked : capture.rows.all Packed.rowOrdered = true := by decide +kernel

theorem price_mono (j : ℤ) :
        Monotone (capture.price j).bid.left ∧ Monotone (capture.price j).bid.right :=
    Packed.prices_mono capture_checked j

end Witsenhausen.Anchor.Discharge.ShapeCert
