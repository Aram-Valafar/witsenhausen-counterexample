import Discharge.ShapeCert.Income.GP090P144S00
import Discharge.ShapeCert.Income.GP090P144S01
import Discharge.ShapeCert.Income.GP090P144S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP090P144Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 90 144 :=
    GP090P144S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 90 144 :=
    GP090P144S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 90 144 :=
    GP090P144S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 90 144 :=
    GP090P144S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 90 144 :=
    (Slice.join 92127
        (Slice.join 91887
        (Slice.join 91767
        GP090P144S00.range320_0
        GP090P144S00.range320_1)
        (Slice.join 92007
        GP090P144S00.range320_2
        GP090P144S00.range320_3))
        (Slice.join 92407
        (Slice.join 92255
        GP090P144S01.range320_4
        GP090P144S01.range320_5)
        (Slice.join 92599
        GP090P144S01.range320_6
        GP090P144S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 90 144 :=
    (Slice.join 91943
        (Slice.join 91783
        GP090P144S01.range420_0
        GP090P144S01.range420_1)
        (Slice.join 92167
        GP090P144S02.range420_2
        GP090P144S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP090P144Done
