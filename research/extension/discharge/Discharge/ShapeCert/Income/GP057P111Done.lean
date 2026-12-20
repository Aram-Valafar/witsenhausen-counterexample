import Discharge.ShapeCert.Income.GP057P111S00
import Discharge.ShapeCert.Income.GP057P111S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP057P111Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 57 111 :=
    GP057P111S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 57 111 :=
    (Slice.join 58335
        (Slice.join 58095
        (Slice.join 57975
        GP057P111S00.range120_0
        GP057P111S00.range120_1)
        (Slice.join 58215
        GP057P111S00.range120_2
        GP057P111S00.range120_3))
        (Slice.join 58575
        (Slice.join 58455
        GP057P111S00.range120_4
        GP057P111S01.range120_5)
        (Slice.join 58711
        GP057P111S01.range120_6
        (Slice.join 58871
        GP057P111S01.range120_7
        GP057P111S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 57 111 :=
    GP057P111S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP057P111Done
