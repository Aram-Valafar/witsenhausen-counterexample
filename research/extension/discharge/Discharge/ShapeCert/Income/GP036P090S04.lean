import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP036P090

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P090S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 90 37364 37375 :=
    scanned GP036P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 90 36352 36783 :=
    scanned GP036P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 90 36784 36883 :=
    scanned GP036P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 90 36884 36963 :=
    scanned GP036P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 90 36964 37027 :=
    scanned GP036P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 90 37028 37083 :=
    scanned GP036P090.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P090S04
