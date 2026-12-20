import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP024P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_9 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24866 24878 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_10 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24879 24891 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_11 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24892 24904 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_12 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24905 24917 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_13 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 24918 24930 :=
    scanned GP024P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078S08
