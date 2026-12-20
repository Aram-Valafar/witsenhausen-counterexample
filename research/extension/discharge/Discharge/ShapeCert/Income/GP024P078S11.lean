import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP024P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 25061 25073 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 25074 25086 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 25087 25087 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S11
