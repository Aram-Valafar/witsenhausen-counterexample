import Discharge.ShapeCert.Income.GP094P149S00
import Discharge.ShapeCert.Income.GP094P149S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP094P149Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 94 149 :=
    GP094P149S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 94 149 :=
    GP094P149S00.range030_0

theorem paid130 : Done (Earns Charts.extra .split₂ .third false)
        .split₂ .third false 94 149 :=
    (Slice.join 96703
        GP094P149S00.range130_0
        GP094P149S00.range130_1)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 94 149 :=
    GP094P149S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 94 149 :=
    GP094P149S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 94 149 :=
    (Slice.join 95983
        (Slice.join 95863
        GP094P149S00.range320_0
        GP094P149S00.range320_1)
        (Slice.join 96103
        GP094P149S00.range320_2
        (Slice.join 96223
        GP094P149S01.range320_3
        GP094P149S01.range320_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP094P149Done
