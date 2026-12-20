import Discharge.ShapeCert.Income.GP079P135S00
import Discharge.ShapeCert.Income.GP079P135S01
import Discharge.ShapeCert.Income.GP079P135S02
import Discharge.ShapeCert.Income.GP079P135S03
import Discharge.ShapeCert.Income.GP079P135S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P135Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 135 :=
    GP079P135S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 135 :=
    GP079P135S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 135 :=
    GP079P135S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 135 :=
    GP079P135S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 135 :=
    (Slice.join 80863
        (Slice.join 80623
        (Slice.join 80503
        GP079P135S00.range320_0
        GP079P135S00.range320_1)
        (Slice.join 80743
        GP079P135S00.range320_2
        GP079P135S00.range320_3))
        (Slice.join 81103
        (Slice.join 80983
        GP079P135S00.range320_4
        GP079P135S01.range320_5)
        (Slice.join 81223
        GP079P135S01.range320_6
        (Slice.join 81343
        GP079P135S01.range320_7
        GP079P135S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 135 :=
    (Slice.join 80863
        (Slice.join 80623
        (Slice.join 80503
        GP079P135S01.range420_0
        GP079P135S01.range420_1)
        (Slice.join 80743
        GP079P135S02.range420_2
        GP079P135S02.range420_3))
        (Slice.join 81103
        (Slice.join 80983
        GP079P135S02.range420_4
        GP079P135S02.range420_5)
        (Slice.join 81223
        GP079P135S02.range420_6
        (Slice.join 81343
        GP079P135S03.range420_7
        GP079P135S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 135 :=
    (Slice.join 81241
        (Slice.join 81113
        GP079P135S03.range520_0
        (Slice.join 81185
        GP079P135S03.range520_1
        GP079P135S03.range520_2))
        (Slice.join 81329
        (Slice.join 81287
        GP079P135S03.range520_3
        GP079P135S04.range520_4)
        (Slice.join 81371
        GP079P135S04.range520_5
        GP079P135S04.range520_6)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P135Done
