import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN037P015

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P015S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_5 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 15 (-38260) (-38225) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_6 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 15 (-38224) (-38189) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_7 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 15 (-38188) (-38145) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_8 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 15 (-38144) (-38097) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_9 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 15 (-38096) (-38037) :=
    scanned GN037P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P015S01
