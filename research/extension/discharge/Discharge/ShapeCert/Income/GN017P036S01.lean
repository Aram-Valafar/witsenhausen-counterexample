import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN017P036

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P036S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_5 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17540) (-17505) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_6 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17504) (-17473) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_7 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17472) (-17441) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_8 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17440) (-17413) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_9 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 (-17412) (-17385) :=
    scanned GN017P036.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P036S01
