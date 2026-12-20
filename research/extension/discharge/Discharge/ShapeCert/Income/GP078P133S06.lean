import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_16 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 80062 80149 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_17 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 80150 80383 :=
    scanned GP078P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133S06
