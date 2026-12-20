import Discharge.ShapeCert.Income.GP041P095S00
import Discharge.ShapeCert.Income.GP041P095S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP041P095Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 41 95 :=
    GP041P095S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 41 95 :=
    (Slice.join 41951
        (Slice.join 41711
        (Slice.join 41591
        GP041P095S00.range120_0
        GP041P095S00.range120_1)
        (Slice.join 41831
        GP041P095S00.range120_2
        GP041P095S00.range120_3))
        (Slice.join 42191
        (Slice.join 42071
        GP041P095S00.range120_4
        GP041P095S01.range120_5)
        (Slice.join 42327
        GP041P095S01.range120_6
        (Slice.join 42487
        GP041P095S01.range120_7
        GP041P095S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 41 95 :=
    GP041P095S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP041P095Done
