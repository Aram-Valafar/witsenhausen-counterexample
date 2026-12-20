import Discharge.ShapeCert.Charts.Crossing

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing

open Transform.Fixed.Recurrence

set_option maxHeartbeats 80000000
set_option maxRecDepth 32768

theorem T112 : Span 14336 14464 := by
    apply certify 14336 7 (rateData% "T112.bin")
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts.Crossing
