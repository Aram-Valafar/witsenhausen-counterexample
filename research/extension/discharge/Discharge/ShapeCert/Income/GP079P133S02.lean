import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P133S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 133 80904 81407 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P133S02
