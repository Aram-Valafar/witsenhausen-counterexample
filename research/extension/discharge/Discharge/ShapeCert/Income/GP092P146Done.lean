import Discharge.ShapeCert.Income.GP092P146S00
import Discharge.ShapeCert.Income.GP092P146S01
import Discharge.ShapeCert.Income.GP092P146S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP092P146Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 92 146 :=
    GP092P146S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 92 146 :=
    GP092P146S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 92 146 :=
    GP092P146S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 92 146 :=
    GP092P146S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 92 146 :=
    (Slice.join 94175
        (Slice.join 93935
        (Slice.join 93815
        GP092P146S00.range320_0
        GP092P146S00.range320_1)
        (Slice.join 94055
        GP092P146S00.range320_2
        GP092P146S00.range320_3))
        (Slice.join 94455
        (Slice.join 94303
        GP092P146S01.range320_4
        GP092P146S01.range320_5)
        (Slice.join 94647
        GP092P146S01.range320_6
        GP092P146S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 92 146 :=
    (Slice.join 93991
        (Slice.join 93831
        GP092P146S01.range420_0
        GP092P146S01.range420_1)
        (Slice.join 94215
        GP092P146S02.range420_2
        GP092P146S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP092P146Done
