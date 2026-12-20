import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP017P070

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 17520 17571 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 17572 17627 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 17628 17691 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 17692 17767 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 17768 17867 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 17868 17919 :=
    scanned GP017P070.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070S04
