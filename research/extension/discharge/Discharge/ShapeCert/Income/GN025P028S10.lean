import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25650) (-25627) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25626) (-25603) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25602) (-25579) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25578) (-25555) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25554) (-25531) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S10
