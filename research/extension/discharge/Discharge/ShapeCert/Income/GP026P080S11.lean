import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27084 27096 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27097 27109 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27110 27122 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_27 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27123 27135 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S11
