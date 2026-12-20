import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN013P040

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_14 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13172) (-13141) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_15 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13140) (-13105) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_16 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13104) (-13065) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_17 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13064) (-13017) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_18 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13016) (-12961) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_19 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-12960) (-12801) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S04
