import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-27) 25 (-27944) (-27857) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-27) 25 (-27856) (-27137) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_0 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28160) (-28137) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_1 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28136) (-28113) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_2 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28112) (-28089) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_3 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 (-28088) (-28065) :=
    scanned GN027P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025S03
