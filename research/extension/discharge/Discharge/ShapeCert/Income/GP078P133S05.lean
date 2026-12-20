import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_10 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79780 79821 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_11 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79822 79863 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_12 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79864 79905 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_13 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79906 79949 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_14 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79950 79999 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_15 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 80000 80061 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S05
