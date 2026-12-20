import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P027

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P027S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25896) (-25873) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25872) (-25849) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25848) (-25820) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25819) (-25089) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P027S05
