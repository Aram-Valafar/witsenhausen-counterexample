import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP079P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range520_10 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80804 80845 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_11 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80846 80887 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_12 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80888 80929 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_13 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80930 80973 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_14 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 80974 81023 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range520_15 : Slice (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 81024 81085 :=
    scanned GP079P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134S05
