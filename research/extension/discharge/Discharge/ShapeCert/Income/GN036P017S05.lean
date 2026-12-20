import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN036P017

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P017S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_25 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36480) (-36457) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_26 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36456) (-36433) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_27 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36432) (-36409) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_28 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36408) (-36385) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_29 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36384) (-36361) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P017S05
