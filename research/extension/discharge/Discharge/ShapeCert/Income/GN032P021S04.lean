import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN032P021

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P021S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_20 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 (-32504) (-32481) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_21 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 (-32480) (-32457) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_22 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 (-32456) (-32433) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_23 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 (-32432) (-32409) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_24 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 (-32408) (-32385) :=
    scanned GN032P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P021S04
