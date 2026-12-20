import Discharge.ShapeCert.Income.GP053P107S00
import Discharge.ShapeCert.Income.GP053P107S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP053P107Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 53 107 :=
    GP053P107S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 53 107 :=
    (Slice.join 54239
        (Slice.join 53999
        (Slice.join 53879
        GP053P107S00.range120_0
        GP053P107S00.range120_1)
        (Slice.join 54119
        GP053P107S00.range120_2
        GP053P107S00.range120_3))
        (Slice.join 54479
        (Slice.join 54359
        GP053P107S00.range120_4
        GP053P107S01.range120_5)
        (Slice.join 54615
        GP053P107S01.range120_6
        (Slice.join 54775
        GP053P107S01.range120_7
        GP053P107S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 53 107 :=
    GP053P107S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP053P107Done
