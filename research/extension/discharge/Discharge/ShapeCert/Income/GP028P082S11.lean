import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29132 29144 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29145 29157 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29158 29170 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_27 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29171 29183 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S11
