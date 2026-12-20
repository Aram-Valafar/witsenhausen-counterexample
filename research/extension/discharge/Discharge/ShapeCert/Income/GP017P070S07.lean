import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP017P070

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17272 17319 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17320 17371 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_12 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17372 17427 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_13 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17428 17491 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_14 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17492 17567 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_15 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 17568 17667 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070S07
