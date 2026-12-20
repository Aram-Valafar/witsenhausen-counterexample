import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN035P018

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_10 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35532) (-35481) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_11 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35480) (-35429) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_12 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35428) (-35377) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_13 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35376) (-35329) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S08
