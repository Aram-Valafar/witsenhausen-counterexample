import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_15 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 28 (-25456) (-25433) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_16 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 28 (-25432) (-25409) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_17 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 28 (-25408) (-25385) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_18 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 28 (-25384) (-25361) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_19 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 28 (-25360) (-25337) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S03
