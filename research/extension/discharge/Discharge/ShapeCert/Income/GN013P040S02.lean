import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN013P040

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_4 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13484) (-13445) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_5 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13444) (-13409) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_6 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13408) (-13377) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_7 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13376) (-13345) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_8 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13344) (-13317) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S02
