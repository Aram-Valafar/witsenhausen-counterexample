import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P024

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 24 (-28820) (-28733) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 24 (-28732) (-28161) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 (-29184) (-29133) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 (-29132) (-29081) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 (-29080) (-29029) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 (-29028) (-28969) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S02
