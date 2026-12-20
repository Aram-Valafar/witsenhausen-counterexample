import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27698) (-27675) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27674) (-27651) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27650) (-27627) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27626) (-27603) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27602) (-27579) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S10
