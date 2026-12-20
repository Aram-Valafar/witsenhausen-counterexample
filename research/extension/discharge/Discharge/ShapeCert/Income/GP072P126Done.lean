import Discharge.ShapeCert.Income.GP072P126S00
import Discharge.ShapeCert.Income.GP072P126S01
import Discharge.ShapeCert.Income.GP072P126S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P126Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 72 126 :=
    GP072P126S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 72 126 :=
    GP072P126S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 72 126 :=
    (Slice.join 73695
        (Slice.join 73455
        (Slice.join 73335
        GP072P126S00.range320_0
        GP072P126S00.range320_1)
        (Slice.join 73575
        GP072P126S00.range320_2
        GP072P126S00.range320_3))
        (Slice.join 73975
        (Slice.join 73823
        GP072P126S00.range320_4
        GP072P126S01.range320_5)
        (Slice.join 74167
        GP072P126S01.range320_6
        GP072P126S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 72 126 :=
    (Slice.join 73511
        (Slice.join 73351
        GP072P126S01.range420_0
        GP072P126S01.range420_1)
        (Slice.join 73735
        GP072P126S01.range420_2
        GP072P126S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP072P126Done
