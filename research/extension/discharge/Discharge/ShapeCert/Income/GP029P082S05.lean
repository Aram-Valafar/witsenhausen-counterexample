import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP029P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29220 29255 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29256 29291 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29292 29327 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29328 29363 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29364 29399 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082S05
