import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_30 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28550 28562 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_31 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28563 28575 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_32 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28576 28588 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_33 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28589 28601 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_34 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28602 28614 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S14
