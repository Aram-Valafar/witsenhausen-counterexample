import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP076P131

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP076P131S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 131 77552 77671 :=
    scanned GP076P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 131 77672 77791 :=
    scanned GP076P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 131 77792 77911 :=
    scanned GP076P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_5 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 131 77912 78031 :=
    scanned GP076P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 131 78032 78151 :=
    scanned GP076P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP076P131S02
