import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP082P137

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83582 83623 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83624 83665 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83666 83707 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83708 83749 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_7 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83750 83791 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_8 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 83792 83833 :=
    scanned GP082P137.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137S04
