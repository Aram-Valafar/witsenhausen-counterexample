import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP083P138

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P138S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 138 85200 85319 :=
    scanned GP083P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 138 85320 85439 :=
    scanned GP083P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 83 138 85440 85503 :=
    scanned GP083P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P138S03
