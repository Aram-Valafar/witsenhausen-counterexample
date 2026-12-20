import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN014P039

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P039S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range200_0 : Slice (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-14) 39 (-14848) (-13825) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_0 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 (-14848) (-14681) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_1 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 (-14680) (-14609) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_2 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 (-14608) (-14553) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_3 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 (-14552) (-14509) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_4 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 (-14508) (-14469) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P039S00
