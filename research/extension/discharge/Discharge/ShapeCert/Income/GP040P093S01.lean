import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP040P093

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40560 40587 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_5 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40588 40615 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_6 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40616 40643 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_7 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40644 40671 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 40672 40699 :=
    scanned GP040P093.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093S01
