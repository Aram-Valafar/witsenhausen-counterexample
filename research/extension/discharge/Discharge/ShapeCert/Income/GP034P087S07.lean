import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP034P087

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 34728 34779 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_12 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 34780 34835 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_13 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 34836 34899 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_14 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 34900 34975 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_15 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 34976 35075 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 35076 35279 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S07
