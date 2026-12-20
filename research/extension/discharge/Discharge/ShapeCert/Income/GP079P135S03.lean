import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P135

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P135S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 135 81224 81343 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 135 81344 81407 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_0 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 80384 81113 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_1 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 81114 81185 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_2 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 81186 81241 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 81242 81287 :=
    scanned GP079P135.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P135S03
