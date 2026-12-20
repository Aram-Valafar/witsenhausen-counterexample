import Discharge.ShapeCert.Income.GP071P127S00
import Discharge.ShapeCert.Income.GP071P127S01
import Discharge.ShapeCert.Income.GP071P127S02
import Discharge.ShapeCert.Income.GP071P127S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP071P127Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 71 127 :=
    GP071P127S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 71 127 :=
    GP071P127S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 71 127 :=
    (Slice.join 72671
        (Slice.join 72431
        (Slice.join 72311
        GP071P127S00.range320_0
        GP071P127S00.range320_1)
        (Slice.join 72551
        GP071P127S00.range320_2
        GP071P127S00.range320_3))
        (Slice.join 72911
        (Slice.join 72791
        GP071P127S00.range320_4
        GP071P127S01.range320_5)
        (Slice.join 73031
        GP071P127S01.range320_6
        (Slice.join 73151
        GP071P127S01.range320_7
        GP071P127S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 71 127 :=
    (Slice.join 72671
        (Slice.join 72431
        (Slice.join 72311
        GP071P127S01.range420_0
        GP071P127S01.range420_1)
        (Slice.join 72551
        GP071P127S02.range420_2
        GP071P127S02.range420_3))
        (Slice.join 72911
        (Slice.join 72791
        GP071P127S02.range420_4
        GP071P127S02.range420_5)
        (Slice.join 73031
        GP071P127S02.range420_6
        (Slice.join 73151
        GP071P127S03.range420_7
        GP071P127S03.range420_8))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP071P127Done
