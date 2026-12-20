import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP017P071

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P071S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 17 71 16896 17919 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 17 71 16896 17919 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 71 16896 17075 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 71 17076 17175 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 71 17176 17251 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 71 17252 17315 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 71 17316 17371 :=
    scanned GP017P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P071S00
