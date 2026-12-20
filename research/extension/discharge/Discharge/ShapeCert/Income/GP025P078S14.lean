import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_30 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25478 25490 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_31 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25491 25503 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_32 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25504 25516 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_33 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25517 25529 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_34 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25530 25542 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S14
