import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP081P137

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 83290 83335 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 83336 83377 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 83378 83419 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 83420 83455 :=
    scanned GP081P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137S04
