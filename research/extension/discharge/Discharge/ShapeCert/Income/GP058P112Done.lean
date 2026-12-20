import Discharge.ShapeCert.Income.GP058P112S00
import Discharge.ShapeCert.Income.GP058P112S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP058P112Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 58 112 :=
    GP058P112S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 112 :=
    (Slice.join 59359
        (Slice.join 59119
        (Slice.join 58999
        GP058P112S00.range120_0
        GP058P112S00.range120_1)
        (Slice.join 59239
        GP058P112S00.range120_2
        GP058P112S00.range120_3))
        (Slice.join 59599
        (Slice.join 59479
        GP058P112S00.range120_4
        GP058P112S01.range120_5)
        (Slice.join 59735
        GP058P112S01.range120_6
        (Slice.join 59895
        GP058P112S01.range120_7
        GP058P112S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 58 112 :=
    GP058P112S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP058P112Done
