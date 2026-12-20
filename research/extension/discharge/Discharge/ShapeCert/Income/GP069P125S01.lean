import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP069P125

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP069P125S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70744 70863 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70864 70983 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 70984 71103 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 69 125 71104 71167 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 69 125 70144 70263 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 69 125 70264 70383 :=
    scanned GP069P125.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP069P125S01
