import Discharge.ShapeCert.Income.GP058P113S00
import Discharge.ShapeCert.Income.GP058P113S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP058P113Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 58 113 :=
    GP058P113S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 113 :=
    (Slice.join 59535
        (Slice.join 59279
        (Slice.join 59111
        GP058P113S00.range120_0
        GP058P113S00.range120_1)
        (Slice.join 59415
        GP058P113S00.range120_2
        GP058P113S00.range120_3))
        (Slice.join 59775
        (Slice.join 59655
        GP058P113S00.range120_4
        GP058P113S01.range120_5)
        (Slice.join 59895
        GP058P113S01.range120_6
        GP058P113S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 58 113 :=
    GP058P113S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP058P113Done
