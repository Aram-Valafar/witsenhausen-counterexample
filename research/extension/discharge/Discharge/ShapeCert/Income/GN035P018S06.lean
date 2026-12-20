import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN035P018

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_30 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 (-35336) (-35329) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-36352) (-36025) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-36024) (-35953) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35952) (-35897) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35896) (-35845) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35844) (-35793) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S06
