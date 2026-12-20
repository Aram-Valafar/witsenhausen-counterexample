import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP033P086

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33704 33755 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_12 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33756 33811 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_13 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33812 33875 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_14 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33876 33951 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_15 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 33952 34051 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 34052 34255 :=
    scanned GP033P086.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086S07
