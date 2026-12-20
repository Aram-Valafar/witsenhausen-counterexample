import Discharge.ShapeCert.Income.GP040P094S00
import Discharge.ShapeCert.Income.GP040P094S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P094Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 40 94 :=
    GP040P094S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 40 94 :=
    (Slice.join 41199
        (Slice.join 41079
        GP040P094S00.range120_0
        GP040P094S00.range120_1)
        (Slice.join 41335
        GP040P094S00.range120_2
        GP040P094S00.range120_3))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 40 94 :=
    GP040P094S00.range210_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 40 94 :=
    GP040P094S00.range220_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 94 :=
    (Slice.join 40803
        (Slice.join 40627
        GP040P094S00.range310_0
        (Slice.join 40727
        GP040P094S01.range310_1
        GP040P094S01.range310_2))
        (Slice.join 40867
        GP040P094S01.range310_3
        (Slice.join 40923
        GP040P094S01.range310_4
        GP040P094S01.range310_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P094Done
