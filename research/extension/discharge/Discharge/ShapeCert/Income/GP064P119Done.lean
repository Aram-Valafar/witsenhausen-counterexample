import Discharge.ShapeCert.Income.GP064P119S00
import Discharge.ShapeCert.Income.GP064P119S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP064P119Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 64 119 :=
    GP064P119S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 64 119 :=
    (Slice.join 65679
        (Slice.join 65423
        (Slice.join 65255
        GP064P119S00.range120_0
        GP064P119S00.range120_1)
        (Slice.join 65559
        GP064P119S00.range120_2
        GP064P119S00.range120_3))
        (Slice.join 65919
        (Slice.join 65799
        GP064P119S00.range120_4
        GP064P119S01.range120_5)
        (Slice.join 66039
        GP064P119S01.range120_6
        GP064P119S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 64 119 :=
    GP064P119S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP064P119Done
