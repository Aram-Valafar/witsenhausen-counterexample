import Discharge.ShapeCert.Income.GP093P148S00
import Discharge.ShapeCert.Income.GP093P148S01
import Discharge.ShapeCert.Income.GP093P148S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P148Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 93 148 :=
    GP093P148S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 93 148 :=
    GP093P148S00.range030_0

theorem paid130 : Done (Earns Charts.extra .split₂ .third false)
        .split₂ .third false 93 148 :=
    GP093P148S00.range130_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 93 148 :=
    GP093P148S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 93 148 :=
    GP093P148S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 148 :=
    (Slice.join 95199
        (Slice.join 94959
        (Slice.join 94839
        GP093P148S00.range320_0
        GP093P148S00.range320_1)
        (Slice.join 95079
        GP093P148S00.range320_2
        GP093P148S00.range320_3))
        (Slice.join 95439
        (Slice.join 95319
        GP093P148S01.range320_4
        GP093P148S01.range320_5)
        (Slice.join 95559
        GP093P148S01.range320_6
        (Slice.join 95679
        GP093P148S01.range320_7
        GP093P148S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 93 148 :=
    (Slice.join 94839
        GP093P148S01.range420_0
        GP093P148S02.range420_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P148Done
