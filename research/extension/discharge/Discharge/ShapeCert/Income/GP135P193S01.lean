import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP135P193

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P193S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range530_2 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 135 193 138208 138447 :=
    scanned GP135P193.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_3 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 135 193 138448 138687 :=
    scanned GP135P193.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_4 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 135 193 138688 138751 :=
    scanned GP135P193.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P193S01
