import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_19 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29067 29079 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_20 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29080 29092 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_21 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29093 29105 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_22 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29106 29118 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_23 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29119 29131 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S10
