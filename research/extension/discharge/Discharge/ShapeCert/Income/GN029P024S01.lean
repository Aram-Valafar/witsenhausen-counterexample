import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN029P024

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN029P024S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_5 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 24 (-29828) (-29793) :=
    scanned GN029P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_6 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 24 (-29792) (-29761) :=
    scanned GN029P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_7 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 24 (-29760) (-29729) :=
    scanned GN029P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_8 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 24 (-29728) (-29701) :=
    scanned GN029P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_9 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 24 (-29700) (-29673) :=
    scanned GN029P024.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN029P024S01
