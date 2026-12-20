import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP023P076

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP023P076S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_20 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 76 23716 23771 :=
    scanned GP023P076.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_21 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 76 23772 23835 :=
    scanned GP023P076.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_22 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 76 23836 23911 :=
    scanned GP023P076.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_23 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 76 23912 24011 :=
    scanned GP023P076.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_24 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 76 24012 24063 :=
    scanned GP023P076.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_0 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 23 76 23040 23075 :=
    scanned GP023P076.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP023P076S04
