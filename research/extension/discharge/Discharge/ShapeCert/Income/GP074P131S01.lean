import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP074P131

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P131S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 131 75864 75983 :=
    scanned GP074P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_6 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 131 75984 76103 :=
    scanned GP074P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_7 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 131 76104 76223 :=
    scanned GP074P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_8 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 131 76224 76287 :=
    scanned GP074P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 74 131 75264 75695 :=
    scanned GP074P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_1 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 74 131 75696 75895 :=
    scanned GP074P131.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P131S01
