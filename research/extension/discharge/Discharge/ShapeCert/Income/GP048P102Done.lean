import Discharge.ShapeCert.Income.GP048P102S00
import Discharge.ShapeCert.Income.GP048P102S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP048P102Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 48 102 :=
    GP048P102S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 48 102 :=
    (Slice.join 49119
        (Slice.join 48879
        (Slice.join 48759
        GP048P102S00.range120_0
        GP048P102S00.range120_1)
        (Slice.join 48999
        GP048P102S00.range120_2
        GP048P102S00.range120_3))
        (Slice.join 49359
        (Slice.join 49239
        GP048P102S00.range120_4
        GP048P102S01.range120_5)
        (Slice.join 49495
        GP048P102S01.range120_6
        (Slice.join 49655
        GP048P102S01.range120_7
        GP048P102S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 48 102 :=
    GP048P102S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP048P102Done
