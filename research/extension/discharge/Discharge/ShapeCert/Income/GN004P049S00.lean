import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN004P049

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN004P049S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-4) 49 (-4608) (-3585) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4608) (-4529) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4528) (-4461) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4460) (-4401) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4400) (-4349) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_4 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4348) (-4301) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN004P049S00
