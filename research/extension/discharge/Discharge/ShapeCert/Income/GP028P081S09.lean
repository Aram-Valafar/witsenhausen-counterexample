import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_5 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28225 28237 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_6 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28238 28250 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_7 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28251 28263 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_8 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28264 28276 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_9 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28277 28289 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S09
