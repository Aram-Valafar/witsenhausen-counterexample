import Discharge.ShapeCert.Income.GP075P129S00
import Discharge.ShapeCert.Income.GP075P129S01
import Discharge.ShapeCert.Income.GP075P129S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P129Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 129 :=
    GP075P129S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 129 :=
    GP075P129S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 75 129 :=
    (Slice.join 76767
        (Slice.join 76527
        (Slice.join 76407
        GP075P129S00.range320_0
        GP075P129S00.range320_1)
        (Slice.join 76647
        GP075P129S00.range320_2
        GP075P129S00.range320_3))
        (Slice.join 77047
        (Slice.join 76895
        GP075P129S00.range320_4
        GP075P129S01.range320_5)
        (Slice.join 77239
        GP075P129S01.range320_6
        GP075P129S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 75 129 :=
    (Slice.join 76583
        (Slice.join 76423
        GP075P129S01.range420_0
        GP075P129S01.range420_1)
        (Slice.join 76807
        GP075P129S01.range420_2
        GP075P129S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P129Done
