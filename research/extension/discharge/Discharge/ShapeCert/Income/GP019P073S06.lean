import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP019P073

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P073S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 19 73 19900 19935 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 19 73 19936 19967 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P073S06
