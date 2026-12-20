import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27461 27473 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27474 27486 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_27 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27487 27499 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_28 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27500 27512 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_29 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27513 27525 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S13
