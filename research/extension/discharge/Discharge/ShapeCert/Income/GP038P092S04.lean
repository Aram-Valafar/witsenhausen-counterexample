import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP038P092

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP038P092S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 38 92 39412 39423 :=
    scanned GP038P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 92 38400 38831 :=
    scanned GP038P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 92 38832 38931 :=
    scanned GP038P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 92 38932 39011 :=
    scanned GP038P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 92 39012 39075 :=
    scanned GP038P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 92 39076 39131 :=
    scanned GP038P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP038P092S04
