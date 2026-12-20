import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN014P039

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P039S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_30 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 (-13832) (-13825) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 39 (-14848) (-14521) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 39 (-14520) (-14449) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 39 (-14448) (-14393) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 39 (-14392) (-14341) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 39 (-14340) (-14289) :=
    scanned GN014P039.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P039S06
