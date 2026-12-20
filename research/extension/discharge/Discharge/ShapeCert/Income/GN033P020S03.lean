import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN033P020

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_15 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33648) (-33625) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_16 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33624) (-33601) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_17 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33600) (-33577) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_18 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33576) (-33553) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_19 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33552) (-33529) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020S03
