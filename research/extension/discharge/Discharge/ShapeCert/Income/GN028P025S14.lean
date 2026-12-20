import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_27 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28242) (-28219) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_28 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28218) (-28195) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_29 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28194) (-28171) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_30 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28170) (-28161) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S14
