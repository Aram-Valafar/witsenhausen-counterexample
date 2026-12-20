import Discharge.ShapeCert.Income.GP044P099S00
import Discharge.ShapeCert.Income.GP044P099S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP044P099Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 44 99 :=
    GP044P099S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 44 99 :=
    (Slice.join 45199
        (Slice.join 44943
        (Slice.join 44775
        GP044P099S00.range120_0
        GP044P099S00.range120_1)
        (Slice.join 45079
        GP044P099S00.range120_2
        GP044P099S00.range120_3))
        (Slice.join 45439
        (Slice.join 45319
        GP044P099S00.range120_4
        GP044P099S01.range120_5)
        (Slice.join 45559
        GP044P099S01.range120_6
        GP044P099S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 44 99 :=
    GP044P099S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP044P099Done
