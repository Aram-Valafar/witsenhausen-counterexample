import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN038P015

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_25 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38528) (-38505) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_26 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38504) (-38481) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_27 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38480) (-38457) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_28 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38456) (-38433) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_29 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38432) (-38409) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015S05
