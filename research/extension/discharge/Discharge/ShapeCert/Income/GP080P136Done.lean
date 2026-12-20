import Discharge.ShapeCert.Income.GP080P136S00
import Discharge.ShapeCert.Income.GP080P136S01
import Discharge.ShapeCert.Income.GP080P136S02
import Discharge.ShapeCert.Income.GP080P136S03
import Discharge.ShapeCert.Income.GP080P136S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P136Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 80 136 :=
    GP080P136S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 80 136 :=
    GP080P136S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 80 136 :=
    GP080P136S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 80 136 :=
    GP080P136S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 80 136 :=
    (Slice.join 81887
        (Slice.join 81647
        (Slice.join 81527
        GP080P136S00.range320_0
        GP080P136S00.range320_1)
        (Slice.join 81767
        GP080P136S00.range320_2
        GP080P136S00.range320_3))
        (Slice.join 82127
        (Slice.join 82007
        GP080P136S01.range320_4
        GP080P136S01.range320_5)
        (Slice.join 82247
        GP080P136S01.range320_6
        (Slice.join 82367
        GP080P136S01.range320_7
        GP080P136S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 80 136 :=
    (Slice.join 81887
        (Slice.join 81647
        (Slice.join 81527
        GP080P136S01.range420_0
        GP080P136S02.range420_1)
        (Slice.join 81767
        GP080P136S02.range420_2
        GP080P136S02.range420_3))
        (Slice.join 82127
        (Slice.join 82007
        GP080P136S02.range420_4
        GP080P136S02.range420_5)
        (Slice.join 82247
        GP080P136S03.range420_6
        (Slice.join 82367
        GP080P136S03.range420_7
        GP080P136S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 136 :=
    (Slice.join 82265
        (Slice.join 82137
        GP080P136S03.range520_0
        (Slice.join 82209
        GP080P136S03.range520_1
        GP080P136S03.range520_2))
        (Slice.join 82353
        (Slice.join 82311
        GP080P136S04.range520_3
        GP080P136S04.range520_4)
        (Slice.join 82395
        GP080P136S04.range520_5
        GP080P136S04.range520_6)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P136Done
