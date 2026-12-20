import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_9 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26889 26901 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_10 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26902 26914 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_11 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26915 26927 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_12 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26928 26940 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_13 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26941 26953 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S08
