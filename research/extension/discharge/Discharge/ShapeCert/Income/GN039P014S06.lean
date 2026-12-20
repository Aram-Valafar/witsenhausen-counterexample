import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN039P014

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_30 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 (-39432) (-39425) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-39) 14 (-40448) (-39865) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-39) 14 (-39864) (-39801) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-39) 14 (-39800) (-39749) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-39) 14 (-39748) (-39697) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-39) 14 (-39696) (-39645) :=
    scanned GN039P014.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014S06
