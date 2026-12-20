import Discharge.ShapeCert.Income.GP080P137S00
import Discharge.ShapeCert.Income.GP080P137S01
import Discharge.ShapeCert.Income.GP080P137S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P137Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 80 137 :=
    GP080P137S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 80 137 :=
    GP080P137S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 80 137 :=
    GP080P137S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 80 137 :=
    GP080P137S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 80 137 :=
    (Slice.join 81887
        (Slice.join 81647
        (Slice.join 81527
        GP080P137S00.range320_0
        GP080P137S00.range320_1)
        (Slice.join 81767
        GP080P137S00.range320_2
        GP080P137S00.range320_3))
        (Slice.join 82127
        (Slice.join 82007
        GP080P137S01.range320_4
        GP080P137S01.range320_5)
        (Slice.join 82247
        GP080P137S01.range320_6
        (Slice.join 82367
        GP080P137S01.range320_7
        GP080P137S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 80 137 :=
    (Slice.join 82039
        (Slice.join 81839
        GP080P137S01.range420_0
        GP080P137S02.range420_1)
        (Slice.join 82191
        GP080P137S02.range420_2
        (Slice.join 82319
        GP080P137S02.range420_3
        GP080P137S02.range420_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P137Done
