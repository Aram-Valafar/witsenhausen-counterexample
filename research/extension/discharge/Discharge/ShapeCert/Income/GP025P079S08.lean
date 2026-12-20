import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_9 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25865 25877 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_10 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25878 25890 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_11 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25891 25903 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_12 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25904 25916 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_13 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25917 25929 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S08
