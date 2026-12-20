import Discharge.ShapeCert.Income.GP073P127S00
import Discharge.ShapeCert.Income.GP073P127S01
import Discharge.ShapeCert.Income.GP073P127S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P127Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 73 127 :=
    GP073P127S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 73 127 :=
    GP073P127S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 73 127 :=
    (Slice.join 74719
        (Slice.join 74479
        (Slice.join 74359
        GP073P127S00.range320_0
        GP073P127S00.range320_1)
        (Slice.join 74599
        GP073P127S00.range320_2
        GP073P127S00.range320_3))
        (Slice.join 74999
        (Slice.join 74847
        GP073P127S00.range320_4
        GP073P127S01.range320_5)
        (Slice.join 75191
        GP073P127S01.range320_6
        GP073P127S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 73 127 :=
    (Slice.join 74535
        (Slice.join 74375
        GP073P127S01.range420_0
        GP073P127S01.range420_1)
        (Slice.join 74759
        GP073P127S01.range420_2
        GP073P127S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P127Done
