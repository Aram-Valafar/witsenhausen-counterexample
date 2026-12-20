import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN036P017

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P017S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_20 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36600) (-36577) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_21 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36576) (-36553) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_22 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36552) (-36529) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_23 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36528) (-36505) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_24 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 (-36504) (-36481) :=
    scanned GN036P017.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P017S04
