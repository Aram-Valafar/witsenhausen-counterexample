import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S16

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_40 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27656 27668 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_41 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27669 27681 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_42 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27682 27694 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_43 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27695 27707 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_44 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27708 27720 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S16
