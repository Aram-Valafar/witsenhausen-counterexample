import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP035P088

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P088S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 35544 35579 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 35580 35619 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 35620 35659 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 35660 35703 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 35704 35751 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P088S06
