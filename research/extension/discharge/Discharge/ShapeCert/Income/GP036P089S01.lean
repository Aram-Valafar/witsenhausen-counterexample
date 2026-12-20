import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP036P089

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36492 36519 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36520 36547 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36548 36575 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36576 36603 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36604 36635 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089S01
