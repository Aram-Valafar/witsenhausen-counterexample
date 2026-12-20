import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP016P069

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16644 16847 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_17 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 16848 16895 :=
    scanned GP016P069.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069S08
