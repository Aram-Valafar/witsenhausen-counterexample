import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN011P042

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN011P042S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_10 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11272) (-11237) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_11 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11236) (-11201) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_12 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11200) (-11165) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_13 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11164) (-11129) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_14 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 (-11128) (-11093) :=
    scanned GN011P042.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN011P042S02
