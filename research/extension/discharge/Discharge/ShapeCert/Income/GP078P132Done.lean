import Discharge.ShapeCert.Income.GP078P132S00
import Discharge.ShapeCert.Income.GP078P132S01
import Discharge.ShapeCert.Income.GP078P132S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P132Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 78 132 :=
    GP078P132S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 78 132 :=
    GP078P132S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 132 :=
    (Slice.join 79839
        (Slice.join 79599
        (Slice.join 79479
        GP078P132S00.range320_0
        GP078P132S00.range320_1)
        (Slice.join 79719
        GP078P132S00.range320_2
        GP078P132S00.range320_3))
        (Slice.join 80119
        (Slice.join 79967
        GP078P132S00.range320_4
        GP078P132S01.range320_5)
        (Slice.join 80311
        GP078P132S01.range320_6
        GP078P132S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 132 :=
    (Slice.join 79655
        (Slice.join 79495
        GP078P132S01.range420_0
        GP078P132S01.range420_1)
        (Slice.join 79879
        GP078P132S01.range420_2
        GP078P132S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P132Done
