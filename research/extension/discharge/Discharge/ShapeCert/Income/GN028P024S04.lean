import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P024

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29088) (-29065) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29064) (-29041) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29040) (-29017) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29016) (-28993) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-28992) (-28969) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S04
