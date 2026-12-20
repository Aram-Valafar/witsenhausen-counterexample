import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP021P075

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P075S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 75 21724 21775 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 75 21776 21823 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 75 21824 21867 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 75 21868 21907 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 75 21908 21947 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P075S05
