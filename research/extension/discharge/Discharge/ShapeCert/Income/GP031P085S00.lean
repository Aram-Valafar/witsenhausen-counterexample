import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP031P085

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P085S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 31 85 31232 32255 :=
    scanned GP031P085.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 85 31232 31411 :=
    scanned GP031P085.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 85 31412 31511 :=
    scanned GP031P085.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 85 31512 31587 :=
    scanned GP031P085.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 85 31588 31651 :=
    scanned GP031P085.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 85 31652 31707 :=
    scanned GP031P085.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P085S00
