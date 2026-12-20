import Discharge.ShapeCert.Income.GP065P119S00
import Discharge.ShapeCert.Income.GP065P119S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP065P119Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 65 119 :=
    GP065P119S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 65 119 :=
    (Slice.join 66527
        (Slice.join 66287
        (Slice.join 66167
        GP065P119S00.range120_0
        GP065P119S00.range120_1)
        (Slice.join 66407
        GP065P119S00.range120_2
        GP065P119S00.range120_3))
        (Slice.join 66767
        (Slice.join 66647
        GP065P119S00.range120_4
        GP065P119S01.range120_5)
        (Slice.join 66903
        GP065P119S01.range120_6
        (Slice.join 67063
        GP065P119S01.range120_7
        GP065P119S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 65 119 :=
    GP065P119S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP065P119Done
