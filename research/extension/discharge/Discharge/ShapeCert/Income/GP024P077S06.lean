import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP024P077

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P077S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 77 24280 24315 :=
    scanned GP024P077.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 77 24316 24355 :=
    scanned GP024P077.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 77 24356 24395 :=
    scanned GP024P077.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 77 24396 24439 :=
    scanned GP024P077.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 77 24440 24487 :=
    scanned GP024P077.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P077S06
