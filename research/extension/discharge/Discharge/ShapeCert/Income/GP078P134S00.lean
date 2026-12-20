import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP078P134

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 78 134 79360 80383 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 78 134 79360 80383 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 134 79360 79479 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 134 79480 79599 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 134 79600 79719 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 134 79720 79839 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 134 79840 79959 :=
    scanned GP078P134.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134S00
