import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 27 81 27136 28159 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 81 27136 27315 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 81 27316 27415 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 81 27416 27491 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 81 27492 27555 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 81 27556 27611 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S00
