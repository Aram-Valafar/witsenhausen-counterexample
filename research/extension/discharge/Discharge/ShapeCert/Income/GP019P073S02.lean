import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP019P073

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P073S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 73 19644 19679 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 73 19680 19715 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 73 19716 19747 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 73 19748 19779 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 73 19780 19811 :=
    scanned GP019P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P073S02
