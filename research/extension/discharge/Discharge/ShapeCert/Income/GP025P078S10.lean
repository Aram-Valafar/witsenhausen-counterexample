import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_10 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25218 25230 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_11 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25231 25243 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_12 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25244 25256 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_13 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25257 25269 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_14 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25270 25282 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S10
