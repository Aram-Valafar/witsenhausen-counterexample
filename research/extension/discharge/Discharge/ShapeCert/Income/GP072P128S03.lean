import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP072P128

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P128S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_7 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 128 74056 74175 :=
    scanned GP072P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_8 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 128 74176 74239 :=
    scanned GP072P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P128S03
