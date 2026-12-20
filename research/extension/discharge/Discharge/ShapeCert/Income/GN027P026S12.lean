import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_17 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27458) (-27435) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_18 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27434) (-27411) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_19 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27410) (-27387) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_20 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27386) (-27363) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_21 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27362) (-27339) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S12
