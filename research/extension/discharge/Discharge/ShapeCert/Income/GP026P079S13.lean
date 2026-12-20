import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26437 26449 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26450 26462 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_27 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26463 26475 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_28 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26476 26488 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_29 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26489 26501 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S13
