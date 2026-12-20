import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN038P015

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_20 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38648) (-38625) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_21 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38624) (-38601) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_22 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38600) (-38577) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_23 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38576) (-38553) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_24 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-38552) (-38529) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015S04
