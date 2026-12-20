import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN034P019

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_10 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34508) (-34457) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_11 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34456) (-34405) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_12 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34404) (-34353) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_13 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 (-34352) (-34305) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019S08
