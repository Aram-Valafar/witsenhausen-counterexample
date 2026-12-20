import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP018P071

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 18 71 17920 18943 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 18 71 17920 18943 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 17920 17947 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 17948 17975 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 17976 18003 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18004 18031 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S00
