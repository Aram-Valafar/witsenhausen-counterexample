import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP033P086

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33316 33351 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33352 33387 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33388 33423 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33424 33459 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33460 33495 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086S05
