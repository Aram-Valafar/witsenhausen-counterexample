import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP022P075

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P075S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22692 22747 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22748 22811 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22812 22887 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22888 22987 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22988 23039 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 22 75 22016 22051 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P075S04
