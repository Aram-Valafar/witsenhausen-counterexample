import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN024P029

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_10 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-24) 29 (-24268) (-24217) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_11 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-24) 29 (-24216) (-24165) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_12 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-24) 29 (-24164) (-24113) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_13 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-24) 29 (-24112) (-24065) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_0 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 29 (-25088) (-24771) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_1 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 29 (-24770) (-24746) :=
    scanned GN024P029.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029S08
