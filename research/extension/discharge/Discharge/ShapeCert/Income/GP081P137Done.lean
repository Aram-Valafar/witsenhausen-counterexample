import Discharge.ShapeCert.Income.GP081P137S00
import Discharge.ShapeCert.Income.GP081P137S01
import Discharge.ShapeCert.Income.GP081P137S02
import Discharge.ShapeCert.Income.GP081P137S03
import Discharge.ShapeCert.Income.GP081P137S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 81 137 :=
    GP081P137S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 81 137 :=
    GP081P137S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 81 137 :=
    GP081P137S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 81 137 :=
    GP081P137S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 81 137 :=
    (Slice.join 82911
        (Slice.join 82671
        (Slice.join 82551
        GP081P137S00.range320_0
        GP081P137S00.range320_1)
        (Slice.join 82791
        GP081P137S00.range320_2
        GP081P137S00.range320_3))
        (Slice.join 83151
        (Slice.join 83031
        GP081P137S01.range320_4
        GP081P137S01.range320_5)
        (Slice.join 83271
        GP081P137S01.range320_6
        (Slice.join 83391
        GP081P137S01.range320_7
        GP081P137S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 137 :=
    (Slice.join 82911
        (Slice.join 82671
        (Slice.join 82551
        GP081P137S01.range420_0
        GP081P137S02.range420_1)
        (Slice.join 82791
        GP081P137S02.range420_2
        GP081P137S02.range420_3))
        (Slice.join 83151
        (Slice.join 83031
        GP081P137S02.range420_4
        GP081P137S02.range420_5)
        (Slice.join 83271
        GP081P137S03.range420_6
        (Slice.join 83391
        GP081P137S03.range420_7
        GP081P137S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 137 :=
    (Slice.join 83289
        (Slice.join 83161
        GP081P137S03.range520_0
        (Slice.join 83233
        GP081P137S03.range520_1
        GP081P137S03.range520_2))
        (Slice.join 83377
        (Slice.join 83335
        GP081P137S04.range520_3
        GP081P137S04.range520_4)
        (Slice.join 83419
        GP081P137S04.range520_5
        GP081P137S04.range520_6)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P137Done
