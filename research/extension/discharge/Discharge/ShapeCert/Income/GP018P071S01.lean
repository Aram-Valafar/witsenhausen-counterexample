import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP018P071

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18032 18059 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18060 18087 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18088 18115 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18116 18143 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 18144 18171 :=
    scanned GP018P071.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071S01
