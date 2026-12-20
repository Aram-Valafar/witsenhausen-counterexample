import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25413 25425 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25426 25438 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_27 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25439 25451 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_28 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25452 25464 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_29 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25465 25477 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S13
