import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S17

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_45 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26697 26709 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_46 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26710 26723 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_47 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26724 26739 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_48 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26740 26759 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_49 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26760 26785 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_50 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 79 26786 27135 :=
    scanned GP026P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P079S17
