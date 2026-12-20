import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S12

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_17 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28482) (-28459) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_18 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28458) (-28435) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_19 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28434) (-28411) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_20 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28410) (-28387) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_21 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28386) (-28363) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S12
