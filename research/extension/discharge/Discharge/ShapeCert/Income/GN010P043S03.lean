import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN010P043

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN010P043S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_15 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-10) 43 (-10068) (-10033) :=
    scanned GN010P043.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_16 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-10) 43 (-10032) (-9993) :=
    scanned GN010P043.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_17 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-10) 43 (-9992) (-9949) :=
    scanned GN010P043.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_18 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-10) 43 (-9948) (-9905) :=
    scanned GN010P043.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_19 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-10) 43 (-9904) (-9857) :=
    scanned GN010P043.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN010P043S03
