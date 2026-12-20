import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP014P067

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_19 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14448 14499 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14500 14555 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14556 14619 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14620 14695 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14696 14795 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 14796 14847 :=
    scanned GP014P067.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067S04
