import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S17

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_45 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25673 25685 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_46 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25686 25699 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_47 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25700 25715 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_48 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25716 25735 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_49 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25736 25761 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_50 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 25762 26111 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S17
