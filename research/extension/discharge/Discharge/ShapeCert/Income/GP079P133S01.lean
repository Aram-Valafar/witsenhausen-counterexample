import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P133S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 133 80992 81143 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 133 81144 81335 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 133 81336 81407 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 133 80384 80519 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 133 80520 80679 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 133 80680 80903 :=
    scanned GP079P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P133S01
