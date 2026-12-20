import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP040P093

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40864 40899 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40900 40939 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40940 41471 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093S03
