import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP040P093

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40700 40731 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40732 40763 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40764 40795 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40796 40827 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40828 40863 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093S02
