import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP029P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29400 29435 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29436 29475 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29476 29515 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29516 29559 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 29560 29607 :=
    scanned GP029P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082S06
