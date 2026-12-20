import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP040P094

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P094S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 94 40628 40727 :=
    scanned GP040P094.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 94 40728 40803 :=
    scanned GP040P094.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 94 40804 40867 :=
    scanned GP040P094.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 94 40868 40923 :=
    scanned GP040P094.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 94 40924 41471 :=
    scanned GP040P094.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P094S01
