import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP034P087

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 34444 34471 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 34472 34499 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 34500 34527 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 34528 34555 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 34556 34587 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S01
