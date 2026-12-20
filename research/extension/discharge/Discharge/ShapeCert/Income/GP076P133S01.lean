import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP076P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP076P133S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 76 133 77912 78031 :=
    scanned GP076P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 76 133 78032 78151 :=
    scanned GP076P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 76 133 78152 78271 :=
    scanned GP076P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 76 133 78272 78335 :=
    scanned GP076P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 133 77312 77743 :=
    scanned GP076P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 133 77744 77943 :=
    scanned GP076P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP076P133S01
