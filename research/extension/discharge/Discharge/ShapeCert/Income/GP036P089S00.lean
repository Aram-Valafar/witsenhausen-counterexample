import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP036P089

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 36 89 36352 37375 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36352 36379 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36380 36407 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36408 36435 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36436 36463 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 36464 36491 :=
    scanned GP036P089.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089S00
