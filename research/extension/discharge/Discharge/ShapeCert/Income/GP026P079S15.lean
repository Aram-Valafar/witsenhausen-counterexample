import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S15

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_35 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26567 26579 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_36 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26580 26592 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_37 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26593 26605 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_38 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26606 26618 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_39 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26619 26631 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S15
