import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 134 80624 80743 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 134 80744 80863 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 134 80864 80983 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_5 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 134 80984 81103 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 134 81104 81223 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S02
