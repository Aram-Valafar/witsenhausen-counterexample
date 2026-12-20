import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_20 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25348 25360 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_21 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25361 25373 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_22 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25374 25386 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_23 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25387 25399 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25400 25412 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S12
