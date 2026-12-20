import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN021P032

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P032S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 32 (-21456) (-21405) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_6 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 32 (-21404) (-21353) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_7 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 32 (-21352) (-21301) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_8 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 32 (-21300) (-21249) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_9 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 32 (-21248) (-21197) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P032S07
