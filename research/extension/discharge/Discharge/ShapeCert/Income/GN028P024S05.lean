import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P024

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-28968) (-28945) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-28944) (-28921) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-28920) (-28892) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 (-28891) (-28161) :=
    scanned GN028P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024S05
