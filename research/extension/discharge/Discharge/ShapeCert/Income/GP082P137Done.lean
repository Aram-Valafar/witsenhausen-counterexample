import Discharge.ShapeCert.Income.GP082P137S00
import Discharge.ShapeCert.Income.GP082P137S01
import Discharge.ShapeCert.Income.GP082P137S02
import Discharge.ShapeCert.Income.GP082P137S03
import Discharge.ShapeCert.Income.GP082P137S04
import Discharge.ShapeCert.Income.GP082P137S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 82 137 :=
    GP082P137S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 82 137 :=
    GP082P137S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 82 137 :=
    GP082P137S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 82 137 :=
    GP082P137S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 82 137 :=
    (Slice.join 83935
        (Slice.join 83695
        (Slice.join 83575
        GP082P137S00.range320_0
        GP082P137S00.range320_1)
        (Slice.join 83815
        GP082P137S00.range320_2
        GP082P137S00.range320_3))
        (Slice.join 84175
        (Slice.join 84055
        GP082P137S01.range320_4
        GP082P137S01.range320_5)
        (Slice.join 84295
        GP082P137S01.range320_6
        (Slice.join 84415
        GP082P137S01.range320_7
        GP082P137S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 82 137 :=
    (Slice.join 83935
        (Slice.join 83695
        (Slice.join 83575
        GP082P137S01.range420_0
        GP082P137S02.range420_1)
        (Slice.join 83815
        GP082P137S02.range420_2
        GP082P137S02.range420_3))
        (Slice.join 84175
        (Slice.join 84055
        GP082P137S02.range420_4
        GP082P137S02.range420_5)
        (Slice.join 84295
        GP082P137S03.range420_6
        (Slice.join 84415
        GP082P137S03.range420_7
        GP082P137S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 82 137 :=
    (Slice.join 83707
        (Slice.join 83581
        (Slice.join 83497
        GP082P137S03.range520_0
        (Slice.join 83539
        GP082P137S03.range520_1
        GP082P137S03.range520_2))
        (Slice.join 83623
        GP082P137S04.range520_3
        (Slice.join 83665
        GP082P137S04.range520_4
        GP082P137S04.range520_5)))
        (Slice.join 83833
        (Slice.join 83749
        GP082P137S04.range520_6
        (Slice.join 83791
        GP082P137S04.range520_7
        GP082P137S04.range520_8))
        (Slice.join 83875
        GP082P137S05.range520_9
        (Slice.join 83919
        GP082P137S05.range520_10
        GP082P137S05.range520_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P137Done
