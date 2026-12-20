import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN022P031

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22504) (-22481) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22480) (-22457) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_12 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22456) (-22433) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_13 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22432) (-22409) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_14 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 (-22408) (-22385) :=
    scanned GN022P031.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031S02
