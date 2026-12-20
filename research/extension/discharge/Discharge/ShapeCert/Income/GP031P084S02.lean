import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP031P084

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P084S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 84 31516 31547 :=
    scanned GP031P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 84 31548 31579 :=
    scanned GP031P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 84 31580 31611 :=
    scanned GP031P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 84 31612 31647 :=
    scanned GP031P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 84 31648 31683 :=
    scanned GP031P084.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P084S02
