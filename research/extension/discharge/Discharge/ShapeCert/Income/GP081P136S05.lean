import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP081P136

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_9 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82810 82851 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_10 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82852 82893 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_11 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82894 82935 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_12 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82936 82977 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_13 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 82978 83021 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_14 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 83022 83071 :=
    scanned GP081P136.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136S05
