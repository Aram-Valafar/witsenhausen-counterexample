import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP093P150

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P150S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 93 150 94720 95743 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range030_0 : Slice (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 93 150 94720 95743 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range130_0 : Slice (Earns Charts.extra .split₂ .third false)
        .split₂ .third false 93 150 94720 95743 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 93 150 94720 95743 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range230_0 : Slice (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 93 150 94720 95743 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 150 94720 94839 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 150 94840 94959 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 150 94960 95079 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 150 95080 95199 :=
    scanned GP093P150.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P150S00
