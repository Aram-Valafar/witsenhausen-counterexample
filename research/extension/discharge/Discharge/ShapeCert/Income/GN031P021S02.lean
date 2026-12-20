import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN031P021

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P021S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 21 (-31892) (-31805) :=
    scanned GN031P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 21 (-31804) (-31233) :=
    scanned GN031P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-31) 21 (-32256) (-32205) :=
    scanned GN031P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-31) 21 (-32204) (-32153) :=
    scanned GN031P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-31) 21 (-32152) (-32101) :=
    scanned GN031P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-31) 21 (-32100) (-32041) :=
    scanned GN031P021.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P021S02
