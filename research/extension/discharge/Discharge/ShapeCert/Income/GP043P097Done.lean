import Discharge.ShapeCert.Income.GP043P097S00
import Discharge.ShapeCert.Income.GP043P097S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP043P097Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 43 97 :=
    GP043P097S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 43 97 :=
    (Slice.join 43999
        (Slice.join 43759
        (Slice.join 43639
        GP043P097S00.range120_0
        GP043P097S00.range120_1)
        (Slice.join 43879
        GP043P097S00.range120_2
        GP043P097S00.range120_3))
        (Slice.join 44239
        (Slice.join 44119
        GP043P097S00.range120_4
        GP043P097S01.range120_5)
        (Slice.join 44375
        GP043P097S01.range120_6
        (Slice.join 44535
        GP043P097S01.range120_7
        GP043P097S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 43 97 :=
    GP043P097S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP043P097Done
