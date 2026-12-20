import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP016P069

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16052 16087 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16088 16123 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16124 16163 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16164 16203 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16204 16247 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S06
