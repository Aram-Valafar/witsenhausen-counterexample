import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP069P126

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP069P126S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 126 70744 70863 :=
    scanned GP069P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 126 70864 70983 :=
    scanned GP069P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 126 70984 71103 :=
    scanned GP069P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 126 71104 71167 :=
    scanned GP069P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 69 126 70144 70575 :=
    scanned GP069P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 69 126 70576 70775 :=
    scanned GP069P126.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP069P126S01
