import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP020P073

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20392 20443 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_12 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20444 20499 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_13 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20500 20563 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_14 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20564 20639 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_15 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20640 20739 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20740 20943 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073S07
