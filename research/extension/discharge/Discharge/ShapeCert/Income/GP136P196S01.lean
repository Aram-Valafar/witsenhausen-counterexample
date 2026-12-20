import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP136P196

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P196S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range530_2 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 196 139296 139535 :=
    scanned GP136P196.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_3 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 196 139536 139775 :=
    scanned GP136P196.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P196S01
