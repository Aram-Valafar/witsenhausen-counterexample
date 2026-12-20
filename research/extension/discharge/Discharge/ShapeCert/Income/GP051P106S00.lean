import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP051P106

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP051P106S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 51 106 51712 52735 :=
    scanned GP051P106.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_0 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 51 106 51712 51943 :=
    scanned GP051P106.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_1 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 51 106 51944 52111 :=
    scanned GP051P106.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_2 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 51 106 52112 52247 :=
    scanned GP051P106.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_3 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 51 106 52248 52367 :=
    scanned GP051P106.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_4 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 51 106 52368 52487 :=
    scanned GP051P106.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP051P106S00
