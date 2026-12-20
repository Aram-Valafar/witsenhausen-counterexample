import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P079

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25799 25812 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_5 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25813 25825 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_6 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25826 25838 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_7 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25839 25851 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_8 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 25852 25864 :=
    scanned GP025P079.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079S07
