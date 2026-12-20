import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 134 80200 80319 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 134 80320 80383 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_0 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 79360 80089 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_1 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 80090 80161 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_2 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 80162 80217 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 80218 80263 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134S03
