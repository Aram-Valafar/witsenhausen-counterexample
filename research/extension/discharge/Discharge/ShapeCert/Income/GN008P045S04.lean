import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN008P045

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN008P045S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_20 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7808) (-7757) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_21 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7756) (-7697) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_22 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7696) (-7681) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN008P045S04
