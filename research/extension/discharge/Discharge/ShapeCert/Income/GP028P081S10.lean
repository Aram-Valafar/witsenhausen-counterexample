import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_10 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28290 28302 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_11 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28303 28315 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_12 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28316 28328 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_13 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28329 28341 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_14 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28342 28354 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S10
