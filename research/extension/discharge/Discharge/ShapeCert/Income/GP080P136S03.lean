import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP080P136

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P136S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 80 136 82128 82247 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 80 136 82248 82367 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 80 136 82368 82431 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_0 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 81408 82137 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_1 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 82138 82209 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_2 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 82210 82265 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P136S03
