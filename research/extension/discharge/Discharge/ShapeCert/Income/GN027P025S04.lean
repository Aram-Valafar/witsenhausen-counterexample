import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_4 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28064) (-28041) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_5 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28040) (-28017) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_6 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28016) (-27993) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_7 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-27992) (-27969) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_8 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-27968) (-27945) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025S04
