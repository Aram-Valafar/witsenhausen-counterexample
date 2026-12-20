import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP073P128

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P128S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 73 128 74480 74599 :=
    scanned GP073P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 73 128 74600 74719 :=
    scanned GP073P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 73 128 74720 74839 :=
    scanned GP073P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_5 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 73 128 74840 74959 :=
    scanned GP073P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 73 128 74960 75079 :=
    scanned GP073P128.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P128S02
