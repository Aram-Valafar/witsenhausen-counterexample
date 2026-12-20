import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP032P086

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP032P086S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 86 32988 33039 :=
    scanned GP032P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 86 33040 33087 :=
    scanned GP032P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 86 33088 33131 :=
    scanned GP032P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 86 33132 33171 :=
    scanned GP032P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 86 33172 33211 :=
    scanned GP032P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP032P086S05
