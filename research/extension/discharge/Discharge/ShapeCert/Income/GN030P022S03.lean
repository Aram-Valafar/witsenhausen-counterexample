import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN030P022

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P022S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 22 (-31016) (-30929) :=
    scanned GN030P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 22 (-30928) (-30209) :=
    scanned GN030P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P022S03
