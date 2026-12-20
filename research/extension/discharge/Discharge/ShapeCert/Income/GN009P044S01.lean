import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN009P044

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN009P044S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_5 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-9) 44 (-9420) (-9377) :=
    scanned GN009P044.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_6 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-9) 44 (-9376) (-9337) :=
    scanned GN009P044.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_7 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-9) 44 (-9336) (-9297) :=
    scanned GN009P044.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_8 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-9) 44 (-9296) (-9261) :=
    scanned GN009P044.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_9 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-9) 44 (-9260) (-9225) :=
    scanned GN009P044.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN009P044S01
