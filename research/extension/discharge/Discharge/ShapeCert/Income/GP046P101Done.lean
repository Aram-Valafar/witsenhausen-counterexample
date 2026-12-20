import Discharge.ShapeCert.Income.GP046P101S00
import Discharge.ShapeCert.Income.GP046P101S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP046P101Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 46 101 :=
    GP046P101S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 101 :=
    (Slice.join 47247
        (Slice.join 46991
        (Slice.join 46823
        GP046P101S00.range120_0
        GP046P101S00.range120_1)
        (Slice.join 47127
        GP046P101S00.range120_2
        GP046P101S00.range120_3))
        (Slice.join 47487
        (Slice.join 47367
        GP046P101S00.range120_4
        GP046P101S01.range120_5)
        (Slice.join 47607
        GP046P101S01.range120_6
        GP046P101S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 46 101 :=
    GP046P101S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP046P101Done
