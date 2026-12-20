import Discharge.ShapeCert.Income.GP049P104S00
import Discharge.ShapeCert.Income.GP049P104S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP049P104Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 49 104 :=
    GP049P104S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 49 104 :=
    (Slice.join 50319
        (Slice.join 50063
        (Slice.join 49895
        GP049P104S00.range120_0
        GP049P104S00.range120_1)
        (Slice.join 50199
        GP049P104S00.range120_2
        GP049P104S00.range120_3))
        (Slice.join 50559
        (Slice.join 50439
        GP049P104S00.range120_4
        GP049P104S01.range120_5)
        (Slice.join 50679
        GP049P104S01.range120_6
        GP049P104S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 49 104 :=
    GP049P104S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP049P104Done
