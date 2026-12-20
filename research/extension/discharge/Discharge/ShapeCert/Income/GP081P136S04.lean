import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP081P136

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_3 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82558 82599 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_4 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82600 82641 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_5 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82642 82683 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_6 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82684 82725 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_7 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82726 82767 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_8 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82768 82809 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136S04
