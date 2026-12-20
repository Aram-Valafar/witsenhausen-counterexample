import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN006P047

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN006P047S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_5 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-6) 47 (-6348) (-6305) :=
    scanned GN006P047.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_6 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-6) 47 (-6304) (-6265) :=
    scanned GN006P047.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_7 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-6) 47 (-6264) (-6225) :=
    scanned GN006P047.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_8 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-6) 47 (-6224) (-6189) :=
    scanned GN006P047.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_9 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-6) 47 (-6188) (-6153) :=
    scanned GN006P047.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN006P047S01
