import Discharge.ShapeCert.Income.GP057P112S00
import Discharge.ShapeCert.Income.GP057P112S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP057P112Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 57 112 :=
    GP057P112S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 57 112 :=
    (Slice.join 58511
        (Slice.join 58255
        (Slice.join 58087
        GP057P112S00.range120_0
        GP057P112S00.range120_1)
        (Slice.join 58391
        GP057P112S00.range120_2
        GP057P112S00.range120_3))
        (Slice.join 58751
        (Slice.join 58631
        GP057P112S00.range120_4
        GP057P112S01.range120_5)
        (Slice.join 58871
        GP057P112S01.range120_6
        GP057P112S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 57 112 :=
    GP057P112S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP057P112Done
