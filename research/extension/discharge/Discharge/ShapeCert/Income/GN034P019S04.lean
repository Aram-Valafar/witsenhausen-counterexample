import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN034P019

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_20 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 19 (-34552) (-34529) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_21 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 19 (-34528) (-34505) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_22 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 19 (-34504) (-34481) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_23 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 19 (-34480) (-34457) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_24 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 19 (-34456) (-34433) :=
    scanned GN034P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019S04
