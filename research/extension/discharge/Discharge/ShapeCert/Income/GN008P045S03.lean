import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN008P045

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN008P045S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_15 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-8020) (-7985) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_16 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7984) (-7945) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_17 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7944) (-7901) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_18 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7900) (-7857) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_19 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 (-7856) (-7809) :=
    scanned GN008P045.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN008P045S03
