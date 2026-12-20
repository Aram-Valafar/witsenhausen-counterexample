import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_16 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 81086 81173 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_17 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 81174 81407 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S06
