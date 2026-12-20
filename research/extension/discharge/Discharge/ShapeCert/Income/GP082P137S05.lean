import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP082P137

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_9 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83834 83875 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_10 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83876 83919 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_11 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83920 84479 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137S05
