import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26920) (-26897) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26896) (-26873) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26872) (-26844) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-26843) (-26113) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026S05
