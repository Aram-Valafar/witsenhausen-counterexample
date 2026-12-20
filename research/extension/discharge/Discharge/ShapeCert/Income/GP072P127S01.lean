import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP072P127

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P127S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 127 73816 73935 :=
    scanned GP072P127.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 127 73936 74055 :=
    scanned GP072P127.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 127 74056 74175 :=
    scanned GP072P127.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 127 74176 74239 :=
    scanned GP072P127.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 127 73216 73335 :=
    scanned GP072P127.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 127 73336 73455 :=
    scanned GP072P127.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P127S01
