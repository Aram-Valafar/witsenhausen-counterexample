import Discharge.ShapeCert.Income.GP061P115S00
import Discharge.ShapeCert.Income.GP061P115S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP061P115Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 61 115 :=
    GP061P115S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 61 115 :=
    (Slice.join 62431
        (Slice.join 62191
        (Slice.join 62071
        GP061P115S00.range120_0
        GP061P115S00.range120_1)
        (Slice.join 62311
        GP061P115S00.range120_2
        GP061P115S00.range120_3))
        (Slice.join 62671
        (Slice.join 62551
        GP061P115S00.range120_4
        GP061P115S01.range120_5)
        (Slice.join 62807
        GP061P115S01.range120_6
        (Slice.join 62967
        GP061P115S01.range120_7
        GP061P115S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 61 115 :=
    GP061P115S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP061P115Done
