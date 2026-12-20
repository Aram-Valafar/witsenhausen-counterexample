import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S15

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_35 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27591 27603 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_36 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27604 27616 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_37 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27617 27629 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_38 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27630 27642 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_39 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27643 27655 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S15
