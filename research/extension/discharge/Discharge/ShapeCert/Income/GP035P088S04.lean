import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP035P088

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P088S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 88 36004 36059 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 88 36060 36123 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 88 36124 36199 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 88 36200 36299 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 88 36300 36351 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 35328 35363 :=
    scanned GP035P088.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P088S04
