import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_15 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27331 27343 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_16 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27344 27356 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_17 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27357 27369 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_18 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27370 27382 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_19 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 27383 27395 :=
    scanned GP027P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080S11
