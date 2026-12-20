import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP080P135

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_15 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 82048 82109 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_16 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 82110 82197 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_17 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 82198 82431 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135S06
