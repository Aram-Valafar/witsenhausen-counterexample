import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79528 79569 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79570 79611 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79612 79653 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_7 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79654 79695 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_8 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79696 79737 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_9 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79738 79779 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S04
