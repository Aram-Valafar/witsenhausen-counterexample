import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_22 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28362) (-28339) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_23 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28338) (-28315) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_24 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28314) (-28291) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_25 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28290) (-28267) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_26 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28266) (-28243) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S13
