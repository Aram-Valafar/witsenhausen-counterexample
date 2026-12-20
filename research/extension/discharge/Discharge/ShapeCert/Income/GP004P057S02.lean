import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP004P057

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP004P057S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_10 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4088 4123 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_11 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4124 4159 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_12 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4160 4195 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_13 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4196 4231 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_14 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4232 4267 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP004P057S02
