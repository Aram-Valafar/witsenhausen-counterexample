import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN022P031

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_10 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-22) 31 (-22220) (-22169) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_11 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-22) 31 (-22168) (-22117) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_12 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-22) 31 (-22116) (-22065) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_13 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-22) 31 (-22064) (-22017) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031S08
