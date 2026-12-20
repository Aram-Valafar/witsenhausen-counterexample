import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP018P071

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18336 18371 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18372 18411 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18412 18451 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18452 18495 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18496 18543 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S03
