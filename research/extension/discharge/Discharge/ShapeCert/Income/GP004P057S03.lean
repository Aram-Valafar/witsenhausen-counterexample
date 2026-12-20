import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP004P057

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP004P057S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_15 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4268 4303 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_16 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4304 4343 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_17 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4344 4387 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_18 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4388 4431 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_19 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 4432 4479 :=
    scanned GP004P057.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP004P057S03
