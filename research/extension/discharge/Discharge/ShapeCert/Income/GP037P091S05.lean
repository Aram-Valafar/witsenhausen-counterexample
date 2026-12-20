import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP037P091

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P091S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 91 38108 38159 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_6 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 91 38160 38207 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_7 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 91 38208 38251 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_8 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 91 38252 38291 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_9 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 91 38292 38331 :=
    scanned GP037P091.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P091S05
