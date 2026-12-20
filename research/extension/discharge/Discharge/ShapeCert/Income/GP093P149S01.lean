import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP093P149

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P149S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 149 95200 95319 :=
    scanned GP093P149.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 149 95320 95439 :=
    scanned GP093P149.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 149 95440 95559 :=
    scanned GP093P149.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 149 95560 95679 :=
    scanned GP093P149.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 149 95680 95743 :=
    scanned GP093P149.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 93 149 94720 95743 :=
    scanned GP093P149.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P149S01
