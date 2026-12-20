import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP080P135

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81534 81575 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81576 81617 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81618 81659 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81660 81701 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_7 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81702 81743 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_8 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 81744 81785 :=
    scanned GP080P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135S04
