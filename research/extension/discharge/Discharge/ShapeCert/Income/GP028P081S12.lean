import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_20 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28420 28432 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_21 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28433 28445 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_22 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28446 28458 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_23 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28459 28471 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28472 28484 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S12
