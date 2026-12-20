import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP006P059

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP006P059S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_5 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5940 5983 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_6 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 5984 6023 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_7 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 6024 6063 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_8 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 6064 6099 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_9 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 6100 6135 :=
    scanned GP006P059.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP006P059S01
