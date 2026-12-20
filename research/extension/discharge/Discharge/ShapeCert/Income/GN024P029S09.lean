import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN024P029

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029S09

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_2 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 29 (-24745) (-24065) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029S09
