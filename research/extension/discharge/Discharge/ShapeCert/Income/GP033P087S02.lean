import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP033P087

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P087S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 87 33980 34015 :=
    scanned GP033P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 87 34016 34051 :=
    scanned GP033P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 87 34052 34083 :=
    scanned GP033P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 87 34084 34115 :=
    scanned GP033P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 87 34116 34147 :=
    scanned GP033P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P087S02
