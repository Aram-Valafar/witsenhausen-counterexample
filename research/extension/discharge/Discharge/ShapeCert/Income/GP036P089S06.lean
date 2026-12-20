import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP036P089

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 89 36568 36603 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 89 36604 36643 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 89 36644 36683 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 89 36684 36727 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 89 36728 36775 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089S06
