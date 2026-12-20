import Discharge.ShapeCert.Income.GP070P127S00
import Discharge.ShapeCert.Income.GP070P127S01
import Discharge.ShapeCert.Income.GP070P127S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP070P127Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 70 127 :=
    GP070P127S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 70 127 :=
    GP070P127S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 70 127 :=
    (Slice.join 71647
        (Slice.join 71407
        (Slice.join 71287
        GP070P127S00.range320_0
        GP070P127S00.range320_1)
        (Slice.join 71527
        GP070P127S00.range320_2
        GP070P127S00.range320_3))
        (Slice.join 71887
        (Slice.join 71767
        GP070P127S00.range320_4
        GP070P127S01.range320_5)
        (Slice.join 72007
        GP070P127S01.range320_6
        (Slice.join 72127
        GP070P127S01.range320_7
        GP070P127S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 70 127 :=
    (Slice.join 71799
        (Slice.join 71599
        GP070P127S01.range420_0
        GP070P127S01.range420_1)
        (Slice.join 71951
        GP070P127S02.range420_2
        (Slice.join 72079
        GP070P127S02.range420_3
        GP070P127S02.range420_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP070P127Done
