import Discharge.ShapeCert.Income.GP049P103S00
import Discharge.ShapeCert.Income.GP049P103S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP049P103Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 49 103 :=
    GP049P103S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 49 103 :=
    (Slice.join 50143
        (Slice.join 49903
        (Slice.join 49783
        GP049P103S00.range120_0
        GP049P103S00.range120_1)
        (Slice.join 50023
        GP049P103S00.range120_2
        GP049P103S00.range120_3))
        (Slice.join 50383
        (Slice.join 50263
        GP049P103S00.range120_4
        GP049P103S01.range120_5)
        (Slice.join 50519
        GP049P103S01.range120_6
        (Slice.join 50679
        GP049P103S01.range120_7
        GP049P103S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 49 103 :=
    GP049P103S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP049P103Done
