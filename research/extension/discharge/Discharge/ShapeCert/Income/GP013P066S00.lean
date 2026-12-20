import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP013P066

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 13 66 12800 13823 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 13 66 12800 12879 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 13 66 12880 12947 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 13 66 12948 13007 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 13 66 13008 13059 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_4 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 13 66 13060 13111 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066S00
