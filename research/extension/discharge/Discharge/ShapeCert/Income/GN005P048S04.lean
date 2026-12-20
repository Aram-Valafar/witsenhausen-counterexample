import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN005P048

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN005P048S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_20 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-5) 48 (-4736) (-4685) :=
    scanned GN005P048.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_21 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-5) 48 (-4684) (-4625) :=
    scanned GN005P048.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_22 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-5) 48 (-4624) (-4609) :=
    scanned GN005P048.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN005P048S04
