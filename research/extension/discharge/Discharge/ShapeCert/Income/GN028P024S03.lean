import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P024

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 (-28968) (-28881) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 (-28880) (-28161) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_0 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29184) (-29161) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_1 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29160) (-29137) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_2 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29136) (-29113) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_3 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-29112) (-29089) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S03
