import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP034P087

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 34980 35035 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 35036 35099 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 35100 35175 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 35176 35275 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 35276 35327 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 34304 34339 :=
    scanned GP034P087.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087S04
