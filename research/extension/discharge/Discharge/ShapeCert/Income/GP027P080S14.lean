import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_30 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27526 27538 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_31 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27539 27551 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_32 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27552 27564 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_33 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27565 27577 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_34 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27578 27590 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S14
