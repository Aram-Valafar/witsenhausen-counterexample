import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN032P021

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P021S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_30 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 (-32264) (-32257) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 21 (-33280) (-32953) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 21 (-32952) (-32881) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 21 (-32880) (-32825) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 21 (-32824) (-32773) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 21 (-32772) (-32721) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P021S06
