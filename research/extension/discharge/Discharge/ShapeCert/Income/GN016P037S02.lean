import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN016P037

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN016P037S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 37 (-16360) (-16337) :=
    scanned GN016P037.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 37 (-16336) (-16313) :=
    scanned GN016P037.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_12 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 37 (-16312) (-16289) :=
    scanned GN016P037.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_13 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 37 (-16288) (-16265) :=
    scanned GN016P037.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_14 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 37 (-16264) (-16241) :=
    scanned GN016P037.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN016P037S02
