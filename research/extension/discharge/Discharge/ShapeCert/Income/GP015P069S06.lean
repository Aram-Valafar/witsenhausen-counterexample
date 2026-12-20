import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP015P069

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P069S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 15 69 15804 15839 :=
    scanned GP015P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 15 69 15840 15871 :=
    scanned GP015P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P069S06
