import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP081P137

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 83152 83271 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 83272 83391 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 83392 83455 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_0 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 82432 83161 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_1 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 83162 83233 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_2 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 83234 83289 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137S03
