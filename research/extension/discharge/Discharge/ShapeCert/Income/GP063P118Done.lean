import Discharge.ShapeCert.Income.GP063P118S00
import Discharge.ShapeCert.Income.GP063P118S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP063P118Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 63 118 :=
    GP063P118S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 63 118 :=
    (Slice.join 64655
        (Slice.join 64399
        (Slice.join 64231
        GP063P118S00.range120_0
        GP063P118S00.range120_1)
        (Slice.join 64535
        GP063P118S00.range120_2
        GP063P118S00.range120_3))
        (Slice.join 64895
        (Slice.join 64775
        GP063P118S00.range120_4
        GP063P118S01.range120_5)
        (Slice.join 65015
        GP063P118S01.range120_6
        GP063P118S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 63 118 :=
    GP063P118S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP063P118Done
