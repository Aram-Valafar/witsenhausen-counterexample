import Discharge.ShapeCert.Income.GP082P138S00
import Discharge.ShapeCert.Income.GP082P138S01
import Discharge.ShapeCert.Income.GP082P138S02
import Discharge.ShapeCert.Income.GP082P138S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P138Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 82 138 :=
    GP082P138S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 82 138 :=
    GP082P138S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 82 138 :=
    GP082P138S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 82 138 :=
    GP082P138S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 82 138 :=
    (Slice.join 83935
        (Slice.join 83695
        (Slice.join 83575
        GP082P138S00.range320_0
        GP082P138S00.range320_1)
        (Slice.join 83815
        GP082P138S00.range320_2
        GP082P138S00.range320_3))
        (Slice.join 84175
        (Slice.join 84055
        GP082P138S01.range320_4
        GP082P138S01.range320_5)
        (Slice.join 84295
        GP082P138S01.range320_6
        (Slice.join 84415
        GP082P138S01.range320_7
        GP082P138S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 82 138 :=
    (Slice.join 83935
        (Slice.join 83695
        (Slice.join 83575
        GP082P138S01.range420_0
        GP082P138S02.range420_1)
        (Slice.join 83815
        GP082P138S02.range420_2
        GP082P138S02.range420_3))
        (Slice.join 84175
        (Slice.join 84055
        GP082P138S02.range420_4
        GP082P138S02.range420_5)
        (Slice.join 84295
        GP082P138S03.range420_6
        (Slice.join 84415
        GP082P138S03.range420_7
        GP082P138S03.range420_8))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P138Done
