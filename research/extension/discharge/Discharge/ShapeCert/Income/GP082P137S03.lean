import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP082P137

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 82 137 84176 84295 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 82 137 84296 84415 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 82 137 84416 84479 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_0 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83456 83497 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_1 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83498 83539 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_2 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83540 83581 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137S03
