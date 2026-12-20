import Discharge.ShapeCert.Charts.Crossing

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing

open Transform.Fixed.Recurrence

set_option maxHeartbeats 80000000
set_option maxRecDepth 32768

theorem T189 : Span 24192 24320 := by
    apply certify 24192 7 (rateData% "T189.bin")
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing
