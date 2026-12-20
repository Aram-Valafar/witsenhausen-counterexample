import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 25 79 26100 26111 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 79 25088 25519 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 79 25520 25619 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 79 25620 25699 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 79 25700 25763 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 79 25764 25819 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S04
