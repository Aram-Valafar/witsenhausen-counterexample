import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_2 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27818) (-27795) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_3 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27794) (-27771) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27770) (-27747) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27746) (-27723) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27722) (-27699) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S09
