import Discharge.ShapeCert.Income.GP056P110S00
import Discharge.ShapeCert.Income.GP056P110S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP056P110Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 56 110 :=
    GP056P110S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 56 110 :=
    (Slice.join 57311
        (Slice.join 57071
        (Slice.join 56951
        GP056P110S00.range120_0
        GP056P110S00.range120_1)
        (Slice.join 57191
        GP056P110S00.range120_2
        GP056P110S00.range120_3))
        (Slice.join 57551
        (Slice.join 57431
        GP056P110S00.range120_4
        GP056P110S01.range120_5)
        (Slice.join 57687
        GP056P110S01.range120_6
        (Slice.join 57847
        GP056P110S01.range120_7
        GP056P110S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 56 110 :=
    GP056P110S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP056P110Done
