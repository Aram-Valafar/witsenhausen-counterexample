import Discharge.ShapeCert.Charts.Crossing

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing

open Transform.Fixed.Recurrence

set_option maxHeartbeats 80000000
set_option maxRecDepth 32768

theorem T126 : Span 16128 16256 := by
    apply certify 16128 7 (rateData% "T126.bin")
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing
