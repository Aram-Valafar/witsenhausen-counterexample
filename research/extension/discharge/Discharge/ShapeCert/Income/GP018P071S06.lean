import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP018P071

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 71 18100 18135 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 71 18136 18171 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 71 18172 18211 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 71 18212 18251 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 71 18252 18295 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S06
