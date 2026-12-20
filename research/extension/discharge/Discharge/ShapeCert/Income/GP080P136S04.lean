import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP080P136

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P136S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 82266 82311 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 82312 82353 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 82354 82395 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 82396 82431 :=
    scanned GP080P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P136S04
