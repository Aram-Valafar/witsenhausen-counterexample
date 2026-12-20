import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP081P137

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 82552 82671 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 82672 82791 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 82792 82911 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 82912 83031 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_5 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 83032 83151 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137S02
