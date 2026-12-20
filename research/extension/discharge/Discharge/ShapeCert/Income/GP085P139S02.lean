import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP085P139

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP085P139S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 85 139 86824 87047 :=
    scanned GP085P139.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 85 139 87048 87551 :=
    scanned GP085P139.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP085P139S02
