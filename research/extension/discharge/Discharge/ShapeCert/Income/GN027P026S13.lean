import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_22 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27338) (-27315) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_23 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27314) (-27291) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_24 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27290) (-27267) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_25 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27266) (-27243) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_26 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27242) (-27219) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S13
