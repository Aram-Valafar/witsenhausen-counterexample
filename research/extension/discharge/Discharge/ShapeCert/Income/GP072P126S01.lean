import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP072P126

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P126S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 126 73824 73975 :=
    scanned GP072P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 126 73976 74167 :=
    scanned GP072P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 126 74168 74239 :=
    scanned GP072P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 126 73216 73351 :=
    scanned GP072P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 126 73352 73511 :=
    scanned GP072P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 126 73512 73735 :=
    scanned GP072P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P126S01
