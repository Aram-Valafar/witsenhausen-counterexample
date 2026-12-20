import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN030P023

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P023S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_30 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-30) 23 (-30216) (-30209) :=
    scanned GN030P023.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 23 (-31232) (-30905) :=
    scanned GN030P023.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 23 (-30904) (-30833) :=
    scanned GN030P023.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 23 (-30832) (-30777) :=
    scanned GN030P023.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 23 (-30776) (-30725) :=
    scanned GN030P023.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 23 (-30724) (-30673) :=
    scanned GN030P023.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P023S06
