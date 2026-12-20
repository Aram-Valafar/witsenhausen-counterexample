import Discharge.ShapeCert.Income.GP065P120S00
import Discharge.ShapeCert.Income.GP065P120S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP065P120Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 65 120 :=
    GP065P120S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 65 120 :=
    (Slice.join 66703
        (Slice.join 66447
        (Slice.join 66279
        GP065P120S00.range120_0
        GP065P120S00.range120_1)
        (Slice.join 66583
        GP065P120S00.range120_2
        GP065P120S00.range120_3))
        (Slice.join 66943
        (Slice.join 66823
        GP065P120S00.range120_4
        GP065P120S01.range120_5)
        (Slice.join 67063
        GP065P120S01.range120_6
        GP065P120S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 65 120 :=
    GP065P120S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP065P120Done
