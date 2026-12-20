import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 133 80200 80319 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 133 80320 80383 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_0 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79360 79401 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_1 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79402 79443 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_2 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79444 79485 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 79486 79527 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S03
