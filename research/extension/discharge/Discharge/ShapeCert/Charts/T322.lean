import Discharge.ShapeCert.Charts.Crossing

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing

open Transform.Fixed.Recurrence

set_option maxHeartbeats 80000000
set_option maxRecDepth 32768

theorem T322 : Span 41216 41344 := by
    apply certify 41216 7 (rateData% "T322.bin")
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing
