import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP037P090

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37592 37627 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37628 37667 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37668 37707 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37708 37751 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 37752 37799 :=
    scanned GP037P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090S06
