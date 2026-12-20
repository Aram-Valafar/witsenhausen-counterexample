import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN017P036

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P036S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_25 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17024) (-17001) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_26 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17000) (-16977) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_27 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-16976) (-16953) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_28 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-16952) (-16929) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_29 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-16928) (-16905) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P036S05
