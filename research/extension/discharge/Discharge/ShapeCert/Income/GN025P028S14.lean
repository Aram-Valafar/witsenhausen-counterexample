import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_27 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25170) (-25147) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_28 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25146) (-25123) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_29 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25122) (-25099) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_30 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25098) (-25089) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S14
