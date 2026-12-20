import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP083P140

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P140S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 140 84912 85111 :=
    scanned GP083P140.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 140 85112 85263 :=
    scanned GP083P140.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 140 85264 85391 :=
    scanned GP083P140.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 140 85392 85503 :=
    scanned GP083P140.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P140S02
