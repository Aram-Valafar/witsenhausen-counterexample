import Discharge.ShapeCert.Income.GP064P118S00
import Discharge.ShapeCert.Income.GP064P118S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP064P118Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 64 118 :=
    GP064P118S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 118 :=
    (Slice.join 65503
        (Slice.join 65263
        (Slice.join 65143
        GP064P118S00.range120_0
        GP064P118S00.range120_1)
        (Slice.join 65383
        GP064P118S00.range120_2
        GP064P118S00.range120_3))
        (Slice.join 65743
        (Slice.join 65623
        GP064P118S00.range120_4
        GP064P118S01.range120_5)
        (Slice.join 65879
        GP064P118S01.range120_6
        (Slice.join 66039
        GP064P118S01.range120_7
        GP064P118S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 64 118 :=
    GP064P118S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP064P118Done
