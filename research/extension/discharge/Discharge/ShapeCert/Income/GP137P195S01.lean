import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP137P195

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P195S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range530_2 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 137 195 140256 140495 :=
    scanned GP137P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range530_3 : Slice (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 137 195 140496 140799 :=
    scanned GP137P195.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P195S01
