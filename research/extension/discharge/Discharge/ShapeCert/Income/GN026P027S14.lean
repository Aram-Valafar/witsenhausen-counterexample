import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P027

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_27 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26194) (-26171) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_28 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26170) (-26147) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_29 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26146) (-26123) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_30 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26122) (-26113) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S14
