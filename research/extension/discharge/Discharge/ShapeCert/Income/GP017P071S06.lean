import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP017P071

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P071S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 71 17852 17887 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 71 17888 17919 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P071S06
