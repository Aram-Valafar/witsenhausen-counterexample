import Discharge.ShapeCert.Income.GP078P134S00
import Discharge.ShapeCert.Income.GP078P134S01
import Discharge.ShapeCert.Income.GP078P134S02
import Discharge.ShapeCert.Income.GP078P134S03
import Discharge.ShapeCert.Income.GP078P134S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 78 134 :=
    GP078P134S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 78 134 :=
    GP078P134S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 134 :=
    (Slice.join 79839
        (Slice.join 79599
        (Slice.join 79479
        GP078P134S00.range320_0
        GP078P134S00.range320_1)
        (Slice.join 79719
        GP078P134S00.range320_2
        GP078P134S00.range320_3))
        (Slice.join 80079
        (Slice.join 79959
        GP078P134S00.range320_4
        GP078P134S01.range320_5)
        (Slice.join 80199
        GP078P134S01.range320_6
        (Slice.join 80319
        GP078P134S01.range320_7
        GP078P134S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 134 :=
    (Slice.join 79839
        (Slice.join 79599
        (Slice.join 79479
        GP078P134S01.range420_0
        GP078P134S01.range420_1)
        (Slice.join 79719
        GP078P134S02.range420_2
        GP078P134S02.range420_3))
        (Slice.join 80079
        (Slice.join 79959
        GP078P134S02.range420_4
        GP078P134S02.range420_5)
        (Slice.join 80199
        GP078P134S02.range420_6
        (Slice.join 80319
        GP078P134S03.range420_7
        GP078P134S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 134 :=
    (Slice.join 80217
        (Slice.join 80089
        GP078P134S03.range520_0
        (Slice.join 80161
        GP078P134S03.range520_1
        GP078P134S03.range520_2))
        (Slice.join 80305
        (Slice.join 80263
        GP078P134S03.range520_3
        GP078P134S04.range520_4)
        (Slice.join 80347
        GP078P134S04.range520_5
        GP078P134S04.range520_6)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P134Done
