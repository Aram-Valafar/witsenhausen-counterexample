import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S10

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_19 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27019 27031 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_20 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27032 27044 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_21 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27045 27057 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_22 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27058 27070 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_23 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 27071 27083 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S10
