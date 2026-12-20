import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP029P083

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P083S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 83 29660 29711 :=
    scanned GP029P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 83 29712 29759 :=
    scanned GP029P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 83 29760 29803 :=
    scanned GP029P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 83 29804 29843 :=
    scanned GP029P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 83 29844 29883 :=
    scanned GP029P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P083S01
