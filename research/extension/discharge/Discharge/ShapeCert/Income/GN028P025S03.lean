import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_15 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 25 (-28528) (-28505) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_16 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 25 (-28504) (-28481) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_17 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 25 (-28480) (-28457) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_18 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 25 (-28456) (-28433) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_19 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 25 (-28432) (-28409) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S03
