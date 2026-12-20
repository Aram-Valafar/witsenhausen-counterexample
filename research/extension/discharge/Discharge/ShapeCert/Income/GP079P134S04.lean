import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80552 80593 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80594 80635 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80636 80677 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_7 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80678 80719 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_8 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80720 80761 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_9 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80762 80803 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S04
