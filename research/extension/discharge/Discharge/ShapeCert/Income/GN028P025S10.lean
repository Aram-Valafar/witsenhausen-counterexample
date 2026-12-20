import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28722) (-28699) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28698) (-28675) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_9 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28674) (-28651) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_10 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28650) (-28627) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_11 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28626) (-28603) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S10
