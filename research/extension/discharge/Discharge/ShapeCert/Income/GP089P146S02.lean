import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP089P146

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP089P146S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 89 146 91056 91255 :=
    scanned GP089P146.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 89 146 91256 91407 :=
    scanned GP089P146.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 89 146 91408 91535 :=
    scanned GP089P146.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 89 146 91536 91647 :=
    scanned GP089P146.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP089P146S02
