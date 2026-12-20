import Discharge.ShapeCert.Income.GP050P105S00
import Discharge.ShapeCert.Income.GP050P105S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP050P105Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 50 105 :=
    GP050P105S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 50 105 :=
    (Slice.join 51343
        (Slice.join 51087
        (Slice.join 50919
        GP050P105S00.range120_0
        GP050P105S00.range120_1)
        (Slice.join 51223
        GP050P105S00.range120_2
        GP050P105S00.range120_3))
        (Slice.join 51583
        (Slice.join 51463
        GP050P105S00.range120_4
        GP050P105S01.range120_5)
        (Slice.join 51703
        GP050P105S01.range120_6
        GP050P105S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 50 105 :=
    GP050P105S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP050P105Done
