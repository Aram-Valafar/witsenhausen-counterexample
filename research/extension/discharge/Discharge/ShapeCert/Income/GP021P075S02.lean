import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP021P075

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P075S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 75 21692 21727 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 75 21728 21763 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 75 21764 21795 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 75 21796 21827 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 75 21828 21859 :=
    scanned GP021P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P075S02
