import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN013P040

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_9 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13316) (-13289) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13288) (-13261) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13260) (-13233) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_12 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13232) (-13205) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_13 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13204) (-13173) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S03
