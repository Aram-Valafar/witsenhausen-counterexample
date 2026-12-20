import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN022P031

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range200_0 : Slice (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-22) 31 (-23040) (-22017) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_0 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-23040) (-22873) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_1 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22872) (-22801) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_2 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22800) (-22745) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_3 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22744) (-22701) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_4 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22700) (-22661) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031S00
