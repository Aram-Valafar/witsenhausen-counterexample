import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26823 26836 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_5 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26837 26849 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_6 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26850 26862 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_7 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26863 26875 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_8 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26876 26888 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S07
