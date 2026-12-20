import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN020P032

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P032S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 32 (-20776) (-20689) :=
    scanned GN020P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 32 (-20688) (-19969) :=
    scanned GN020P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P032S03
