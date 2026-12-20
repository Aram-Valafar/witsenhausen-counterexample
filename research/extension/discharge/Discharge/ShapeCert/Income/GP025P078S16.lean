import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S16

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_40 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25608 25620 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_41 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25621 25633 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_42 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25634 25646 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_43 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25647 25659 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_44 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25660 25672 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S16
