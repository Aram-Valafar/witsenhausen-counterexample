import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP134P193

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P193S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range530_2 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 134 193 137184 137423 :=
    scanned GP134P193.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_3 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 134 193 137424 137663 :=
    scanned GP134P193.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_4 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 134 193 137664 137727 :=
    scanned GP134P193.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P193S01
