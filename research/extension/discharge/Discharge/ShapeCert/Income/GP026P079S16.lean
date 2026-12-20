import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S16

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_40 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26632 26644 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_41 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26645 26657 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_42 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26658 26670 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_43 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26671 26683 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_44 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26684 26696 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S16
