import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN033P020

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_25 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33408) (-33385) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_26 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33384) (-33361) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_27 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33360) (-33337) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_28 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33336) (-33313) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_29 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33312) (-33289) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020S05
