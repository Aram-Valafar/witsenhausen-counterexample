import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25530) (-25507) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_13 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25506) (-25483) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_14 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25482) (-25459) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_15 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25458) (-25435) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_16 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25434) (-25411) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S11
