import Discharge.ShapeCert.Income.GP044P098S00
import Discharge.ShapeCert.Income.GP044P098S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP044P098Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 44 98 :=
    GP044P098S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 44 98 :=
    (Slice.join 45023
        (Slice.join 44783
        (Slice.join 44663
        GP044P098S00.range120_0
        GP044P098S00.range120_1)
        (Slice.join 44903
        GP044P098S00.range120_2
        GP044P098S00.range120_3))
        (Slice.join 45263
        (Slice.join 45143
        GP044P098S00.range120_4
        GP044P098S01.range120_5)
        (Slice.join 45399
        GP044P098S01.range120_6
        (Slice.join 45559
        GP044P098S01.range120_7
        GP044P098S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 44 98 :=
    GP044P098S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP044P098Done
