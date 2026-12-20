import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP017P070

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17668 17871 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17872 17919 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070S08
