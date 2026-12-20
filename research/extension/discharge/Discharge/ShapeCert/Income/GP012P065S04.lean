import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP012P065

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP012P065S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_20 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 12 65 12672 12723 :=
    scanned GP012P065.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_21 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 12 65 12724 12783 :=
    scanned GP012P065.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_22 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 12 65 12784 12799 :=
    scanned GP012P065.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 12 65 11776 12799 :=
    scanned GP012P065.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP012P065S04
