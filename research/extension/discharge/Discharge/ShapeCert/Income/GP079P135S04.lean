import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P135

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P135S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 81288 81329 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 81330 81371 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 81372 81407 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P135S04
