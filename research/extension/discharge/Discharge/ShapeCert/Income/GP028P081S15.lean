import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP028P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S15

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_35 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28615 28627 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_36 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28628 28640 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_37 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28641 28653 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_38 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28654 28666 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_39 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 28667 28679 :=
    scanned GP028P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081S15
