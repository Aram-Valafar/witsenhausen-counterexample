import Discharge.ShapeCert.Income.GP063P117S00
import Discharge.ShapeCert.Income.GP063P117S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP063P117Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 63 117 :=
    GP063P117S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 63 117 :=
    (Slice.join 64479
        (Slice.join 64239
        (Slice.join 64119
        GP063P117S00.range120_0
        GP063P117S00.range120_1)
        (Slice.join 64359
        GP063P117S00.range120_2
        GP063P117S00.range120_3))
        (Slice.join 64719
        (Slice.join 64599
        GP063P117S00.range120_4
        GP063P117S01.range120_5)
        (Slice.join 64855
        GP063P117S01.range120_6
        (Slice.join 65015
        GP063P117S01.range120_7
        GP063P117S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 63 117 :=
    GP063P117S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP063P117Done
