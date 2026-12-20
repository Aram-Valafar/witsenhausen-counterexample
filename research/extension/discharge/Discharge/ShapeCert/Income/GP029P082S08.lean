import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP029P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 30160 30207 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_0 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 29 82 29184 29196 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_1 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 29 82 29197 29209 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_2 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 29 82 29210 29222 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_3 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 29 82 29223 29235 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 29 82 29236 30207 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082S08
