import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP025P078

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 78 25124 25159 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 78 25160 25195 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 78 25196 25231 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 78 25232 25267 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 78 25268 25303 :=
    scanned GP025P078.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078S05
