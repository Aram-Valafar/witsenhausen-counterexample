import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP043P097

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP043P097S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range120_5 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 43 97 44120 44239 :=
    scanned GP043P097.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_6 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 43 97 44240 44375 :=
    scanned GP043P097.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_7 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 43 97 44376 44535 :=
    scanned GP043P097.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_8 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 43 97 44536 44543 :=
    scanned GP043P097.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 43 97 43520 44543 :=
    scanned GP043P097.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP043P097S01
