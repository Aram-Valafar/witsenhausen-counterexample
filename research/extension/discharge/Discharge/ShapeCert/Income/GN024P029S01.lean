import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN024P029

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_5 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 29 (-24708) (-24673) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_6 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 29 (-24672) (-24641) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_7 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 29 (-24640) (-24609) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_8 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 29 (-24608) (-24581) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_9 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 29 (-24580) (-24553) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029S01
