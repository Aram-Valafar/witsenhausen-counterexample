import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-27944) (-27921) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-27920) (-27897) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-27896) (-27868) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-27867) (-27137) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025S05
