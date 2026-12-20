import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP020P073

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20004 20039 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20040 20075 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20076 20111 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20112 20147 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 20148 20183 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073S05
