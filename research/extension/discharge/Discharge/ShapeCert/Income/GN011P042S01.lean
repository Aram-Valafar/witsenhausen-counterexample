import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN011P042

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN011P042S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_5 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11468) (-11425) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_6 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11424) (-11385) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_7 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11384) (-11345) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_8 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11344) (-11309) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_9 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11308) (-11273) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN011P042S01
