import Discharge.ShapeCert.Income.GP042P097S00
import Discharge.ShapeCert.Income.GP042P097S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP042P097Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 42 97 :=
    GP042P097S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 42 97 :=
    (Slice.join 43151
        (Slice.join 42895
        (Slice.join 42727
        GP042P097S00.range120_0
        GP042P097S00.range120_1)
        (Slice.join 43031
        GP042P097S00.range120_2
        GP042P097S00.range120_3))
        (Slice.join 43391
        (Slice.join 43271
        GP042P097S00.range120_4
        GP042P097S01.range120_5)
        (Slice.join 43511
        GP042P097S01.range120_6
        GP042P097S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 42 97 :=
    GP042P097S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP042P097Done
