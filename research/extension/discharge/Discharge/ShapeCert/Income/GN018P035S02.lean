import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN018P035

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN018P035S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 35 (-18408) (-18385) :=
    scanned GN018P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 35 (-18384) (-18361) :=
    scanned GN018P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_12 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 35 (-18360) (-18337) :=
    scanned GN018P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_13 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 35 (-18336) (-18313) :=
    scanned GN018P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_14 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 35 (-18312) (-18289) :=
    scanned GN018P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN018P035S02
