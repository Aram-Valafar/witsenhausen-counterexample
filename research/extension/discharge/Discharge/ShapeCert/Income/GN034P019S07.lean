import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN034P019

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34768) (-34717) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_6 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34716) (-34665) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_7 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34664) (-34613) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_8 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34612) (-34561) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_9 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34560) (-34509) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019S07
