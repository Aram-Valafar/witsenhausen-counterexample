import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P082

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_14 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29002 29014 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_15 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29015 29027 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_16 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29028 29040 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_17 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29041 29053 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_18 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 29054 29066 :=
    scanned GP028P082.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082S09
