import Discharge.ShapeCert.Income.GP050P104S00
import Discharge.ShapeCert.Income.GP050P104S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP050P104Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 50 104 :=
    GP050P104S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 50 104 :=
    (Slice.join 51167
        (Slice.join 50927
        (Slice.join 50807
        GP050P104S00.range120_0
        GP050P104S00.range120_1)
        (Slice.join 51047
        GP050P104S00.range120_2
        GP050P104S00.range120_3))
        (Slice.join 51407
        (Slice.join 51287
        GP050P104S00.range120_4
        GP050P104S01.range120_5)
        (Slice.join 51543
        GP050P104S01.range120_6
        (Slice.join 51703
        GP050P104S01.range120_7
        GP050P104S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 50 104 :=
    GP050P104S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP050P104Done
