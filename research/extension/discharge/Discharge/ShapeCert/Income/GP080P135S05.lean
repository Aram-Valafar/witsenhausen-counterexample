import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP080P135

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_9 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81786 81827 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_10 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81828 81869 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_11 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81870 81911 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_12 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81912 81953 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_13 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81954 81997 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_14 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81998 82047 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135S05
