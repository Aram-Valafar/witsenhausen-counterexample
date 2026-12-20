import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_17 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25410) (-25387) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_18 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25386) (-25363) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_19 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25362) (-25339) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_20 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25338) (-25315) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_21 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25314) (-25291) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S12
