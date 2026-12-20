import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN021P032

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P032S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 32 (-21480) (-21457) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 32 (-21456) (-21433) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_12 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 32 (-21432) (-21409) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_13 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 32 (-21408) (-21385) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_14 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 32 (-21384) (-21361) :=
    scanned GN021P032.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P032S02
