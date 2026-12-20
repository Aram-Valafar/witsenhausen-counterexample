import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P027

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P027S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-26016) (-25993) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25992) (-25969) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25968) (-25945) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25944) (-25921) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 (-25920) (-25897) :=
    scanned GN025P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P027S04
