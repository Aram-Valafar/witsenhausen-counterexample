import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP006P059

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP006P059S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 6 59 5632 6655 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5632 5711 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5712 5779 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5780 5839 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5840 5891 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_4 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5892 5939 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP006P059S00
