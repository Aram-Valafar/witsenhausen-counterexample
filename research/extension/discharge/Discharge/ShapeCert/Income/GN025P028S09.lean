import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_2 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25770) (-25747) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_3 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25746) (-25723) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25722) (-25699) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25698) (-25675) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25674) (-25651) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S09
