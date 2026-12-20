import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP136P195

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P195S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range530_2 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 195 139232 139471 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_3 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 195 139472 139711 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_4 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 195 139712 139775 :=
    scanned GP136P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P195S01
