import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN031P022

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P022S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_15 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 22 (-31600) (-31577) :=
    scanned GN031P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_16 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 22 (-31576) (-31553) :=
    scanned GN031P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_17 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 22 (-31552) (-31529) :=
    scanned GN031P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_18 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 22 (-31528) (-31505) :=
    scanned GN031P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_19 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 22 (-31504) (-31481) :=
    scanned GN031P022.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P022S03
