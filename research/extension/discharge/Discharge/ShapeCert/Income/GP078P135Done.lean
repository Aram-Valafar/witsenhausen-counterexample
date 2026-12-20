import Discharge.ShapeCert.Income.GP078P135S00
import Discharge.ShapeCert.Income.GP078P135S01
import Discharge.ShapeCert.Income.GP078P135S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P135Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 78 135 :=
    GP078P135S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 78 135 :=
    GP078P135S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 135 :=
    (Slice.join 79839
        (Slice.join 79599
        (Slice.join 79479
        GP078P135S00.range320_0
        GP078P135S00.range320_1)
        (Slice.join 79719
        GP078P135S00.range320_2
        GP078P135S00.range320_3))
        (Slice.join 80079
        (Slice.join 79959
        GP078P135S00.range320_4
        GP078P135S01.range320_5)
        (Slice.join 80199
        GP078P135S01.range320_6
        (Slice.join 80319
        GP078P135S01.range320_7
        GP078P135S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 135 :=
    (Slice.join 79991
        (Slice.join 79791
        GP078P135S01.range420_0
        GP078P135S01.range420_1)
        (Slice.join 80143
        GP078P135S02.range420_2
        (Slice.join 80271
        GP078P135S02.range420_3
        GP078P135S02.range420_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P135Done
