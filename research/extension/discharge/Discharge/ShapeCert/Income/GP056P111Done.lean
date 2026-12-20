import Discharge.ShapeCert.Income.GP056P111S00
import Discharge.ShapeCert.Income.GP056P111S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP056P111Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 56 111 :=
    GP056P111S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 56 111 :=
    (Slice.join 57487
        (Slice.join 57231
        (Slice.join 57063
        GP056P111S00.range120_0
        GP056P111S00.range120_1)
        (Slice.join 57367
        GP056P111S00.range120_2
        GP056P111S00.range120_3))
        (Slice.join 57727
        (Slice.join 57607
        GP056P111S00.range120_4
        GP056P111S01.range120_5)
        (Slice.join 57847
        GP056P111S01.range120_6
        GP056P111S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 56 111 :=
    GP056P111S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP056P111Done
