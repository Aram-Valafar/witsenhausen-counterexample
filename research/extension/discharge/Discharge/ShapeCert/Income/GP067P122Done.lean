import Discharge.ShapeCert.Income.GP067P122S00
import Discharge.ShapeCert.Income.GP067P122S01
import Discharge.ShapeCert.Income.GP067P122S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP067P122Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 67 122 :=
    GP067P122S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 67 122 :=
    GP067P122S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 67 122 :=
    (Slice.join 68575
        (Slice.join 68335
        (Slice.join 68215
        GP067P122S00.range320_0
        GP067P122S00.range320_1)
        (Slice.join 68455
        GP067P122S00.range320_2
        GP067P122S00.range320_3))
        (Slice.join 68815
        (Slice.join 68695
        GP067P122S00.range320_4
        GP067P122S01.range320_5)
        (Slice.join 68935
        GP067P122S01.range320_6
        (Slice.join 69055
        GP067P122S01.range320_7
        GP067P122S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 67 122 :=
    (Slice.join 68767
        (Slice.join 68527
        GP067P122S01.range420_0
        (Slice.join 68647
        GP067P122S01.range420_1
        GP067P122S02.range420_2))
        (Slice.join 68887
        GP067P122S02.range420_3
        (Slice.join 69007
        GP067P122S02.range420_4
        GP067P122S02.range420_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP067P122Done
