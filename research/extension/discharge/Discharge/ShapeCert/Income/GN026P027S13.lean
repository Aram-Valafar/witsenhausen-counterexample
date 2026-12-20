import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P027

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_22 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26314) (-26291) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_23 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26290) (-26267) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_24 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26266) (-26243) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_25 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26242) (-26219) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_26 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26218) (-26195) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S13
