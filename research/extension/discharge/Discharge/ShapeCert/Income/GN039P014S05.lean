import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN039P014

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_25 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39552) (-39529) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_26 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39528) (-39505) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_27 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39504) (-39481) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_28 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39480) (-39457) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_29 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39456) (-39433) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014S05
