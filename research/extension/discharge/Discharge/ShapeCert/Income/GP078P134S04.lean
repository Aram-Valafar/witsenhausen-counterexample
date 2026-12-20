import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 80264 80305 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 80306 80347 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 80348 80383 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134S04
