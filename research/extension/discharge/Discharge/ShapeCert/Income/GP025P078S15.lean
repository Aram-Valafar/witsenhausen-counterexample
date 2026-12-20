import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S15

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_35 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25543 25555 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_36 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25556 25568 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_37 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25569 25581 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_38 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25582 25594 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_39 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25595 25607 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S15
