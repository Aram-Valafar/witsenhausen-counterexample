import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27578) (-27555) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_13 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27554) (-27531) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_14 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27530) (-27507) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_15 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27506) (-27483) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_16 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27482) (-27459) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S11
