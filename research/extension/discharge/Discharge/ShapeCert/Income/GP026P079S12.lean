import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_20 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26372 26384 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_21 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26385 26397 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_22 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26398 26410 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_23 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26411 26423 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26424 26436 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S12
