import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN004P049

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN004P049S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_10 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4104) (-4069) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_11 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4068) (-4033) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_12 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-4032) (-3997) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_13 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-3996) (-3961) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_14 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 (-3960) (-3925) :=
    scanned GN004P049.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN004P049S02
