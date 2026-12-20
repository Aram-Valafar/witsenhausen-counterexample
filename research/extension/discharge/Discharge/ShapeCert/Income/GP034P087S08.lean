import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP034P087

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 35280 35327 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S08
