import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN038P015

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range200_0 : Slice (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-38) 15 (-39424) (-38401) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_0 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-39424) (-39257) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_1 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-39256) (-39185) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_2 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-39184) (-39129) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_3 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-39128) (-39085) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_4 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 (-39084) (-39045) :=
    scanned GN038P015.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015S00
