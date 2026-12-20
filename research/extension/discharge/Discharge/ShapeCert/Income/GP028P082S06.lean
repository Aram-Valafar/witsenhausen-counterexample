import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 28 82 29116 29151 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 28 82 29152 29183 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_0 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28160 28809 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_1 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28810 28834 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_2 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28835 28854 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_3 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 28855 28870 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S06
