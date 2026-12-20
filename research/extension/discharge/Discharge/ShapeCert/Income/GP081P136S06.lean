import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP081P136

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_15 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 83072 83133 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_16 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 83134 83221 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_17 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 83222 83455 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136S06
