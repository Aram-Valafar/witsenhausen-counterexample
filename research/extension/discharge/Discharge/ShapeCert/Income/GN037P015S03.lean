import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN037P015

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P015S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-37) 15 (-38184) (-38097) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-37) 15 (-38096) (-37377) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P015S03
