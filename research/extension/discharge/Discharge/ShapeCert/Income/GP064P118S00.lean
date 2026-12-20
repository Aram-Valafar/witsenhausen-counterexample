import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP064P118

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP064P118S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 64 118 65024 66047 :=
    scanned GP064P118.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_0 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 118 65024 65143 :=
    scanned GP064P118.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_1 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 118 65144 65263 :=
    scanned GP064P118.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_2 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 118 65264 65383 :=
    scanned GP064P118.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_3 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 118 65384 65503 :=
    scanned GP064P118.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_4 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 118 65504 65623 :=
    scanned GP064P118.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP064P118S00
