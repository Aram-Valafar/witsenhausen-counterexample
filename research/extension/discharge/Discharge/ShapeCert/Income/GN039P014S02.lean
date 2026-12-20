import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN039P014

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39912) (-39889) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39888) (-39865) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_12 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39864) (-39841) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_13 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39840) (-39817) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_14 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39816) (-39793) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014S02
