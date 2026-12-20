import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP035P089

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P089S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 89 36340 36351 :=
    scanned GP035P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 89 35328 35759 :=
    scanned GP035P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 89 35760 35859 :=
    scanned GP035P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 89 35860 35939 :=
    scanned GP035P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 89 35940 36003 :=
    scanned GP035P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 89 36004 36059 :=
    scanned GP035P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P089S04
