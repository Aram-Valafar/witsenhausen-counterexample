import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP015P068

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 15 68 15620 15823 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 15 68 15824 15871 :=
    scanned GP015P068.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068S08
