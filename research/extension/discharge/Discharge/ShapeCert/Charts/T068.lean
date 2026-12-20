import Discharge.ShapeCert.Charts.Crossing

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing

open Transform.Fixed.Recurrence

set_option maxHeartbeats 80000000
set_option maxRecDepth 32768

theorem T068 : Span 8704 8832 := by
    apply certify 8704 7 (rateData% "T068.bin")
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing
