import Discharge.ShapeCert.Income.GP091P145S00
import Discharge.ShapeCert.Income.GP091P145S01
import Discharge.ShapeCert.Income.GP091P145S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP091P145Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 91 145 :=
    GP091P145S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 91 145 :=
    GP091P145S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 91 145 :=
    GP091P145S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 91 145 :=
    GP091P145S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 91 145 :=
    (Slice.join 93151
        (Slice.join 92911
        (Slice.join 92791
        GP091P145S00.range320_0
        GP091P145S00.range320_1)
        (Slice.join 93031
        GP091P145S00.range320_2
        GP091P145S00.range320_3))
        (Slice.join 93431
        (Slice.join 93279
        GP091P145S01.range320_4
        GP091P145S01.range320_5)
        (Slice.join 93623
        GP091P145S01.range320_6
        GP091P145S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 91 145 :=
    (Slice.join 92967
        (Slice.join 92807
        GP091P145S01.range420_0
        GP091P145S01.range420_1)
        (Slice.join 93191
        GP091P145S02.range420_2
        GP091P145S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP091P145Done
