import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP033P086

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 34256 34303 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086S08
