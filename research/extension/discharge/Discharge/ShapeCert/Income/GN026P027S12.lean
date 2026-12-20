import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P027

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_17 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26434) (-26411) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_18 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26410) (-26387) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_19 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26386) (-26363) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_20 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26362) (-26339) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_21 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 27 (-26338) (-26315) :=
    scanned GN026P027.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P027S12
