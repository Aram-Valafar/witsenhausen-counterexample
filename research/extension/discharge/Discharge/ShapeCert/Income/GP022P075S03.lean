import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP022P075

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P075S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22468 22507 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22508 22547 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22548 22591 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22592 22639 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 22640 22691 :=
    scanned GP022P075.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P075S03
