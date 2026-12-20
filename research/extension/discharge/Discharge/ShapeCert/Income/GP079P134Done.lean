import Discharge.ShapeCert.Income.GP079P134S00
import Discharge.ShapeCert.Income.GP079P134S01
import Discharge.ShapeCert.Income.GP079P134S02
import Discharge.ShapeCert.Income.GP079P134S03
import Discharge.ShapeCert.Income.GP079P134S04
import Discharge.ShapeCert.Income.GP079P134S05
import Discharge.ShapeCert.Income.GP079P134S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 134 :=
    GP079P134S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 134 :=
    GP079P134S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 134 :=
    GP079P134S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 134 :=
    GP079P134S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 134 :=
    (Slice.join 80863
        (Slice.join 80623
        (Slice.join 80503
        GP079P134S00.range320_0
        GP079P134S00.range320_1)
        (Slice.join 80743
        GP079P134S00.range320_2
        GP079P134S00.range320_3))
        (Slice.join 81103
        (Slice.join 80983
        GP079P134S00.range320_4
        GP079P134S01.range320_5)
        (Slice.join 81223
        GP079P134S01.range320_6
        (Slice.join 81343
        GP079P134S01.range320_7
        GP079P134S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 79 134 :=
    (Slice.join 80863
        (Slice.join 80623
        (Slice.join 80503
        GP079P134S01.range420_0
        GP079P134S01.range420_1)
        (Slice.join 80743
        GP079P134S02.range420_2
        GP079P134S02.range420_3))
        (Slice.join 81103
        (Slice.join 80983
        GP079P134S02.range420_4
        GP079P134S02.range420_5)
        (Slice.join 81223
        GP079P134S02.range420_6
        (Slice.join 81343
        GP079P134S03.range420_7
        GP079P134S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 79 134 :=
    (Slice.join 80761
        (Slice.join 80551
        (Slice.join 80467
        (Slice.join 80425
        GP079P134S03.range520_0
        GP079P134S03.range520_1)
        (Slice.join 80509
        GP079P134S03.range520_2
        GP079P134S03.range520_3))
        (Slice.join 80635
        (Slice.join 80593
        GP079P134S04.range520_4
        GP079P134S04.range520_5)
        (Slice.join 80677
        GP079P134S04.range520_6
        (Slice.join 80719
        GP079P134S04.range520_7
        GP079P134S04.range520_8))))
        (Slice.join 80929
        (Slice.join 80845
        (Slice.join 80803
        GP079P134S04.range520_9
        GP079P134S05.range520_10)
        (Slice.join 80887
        GP079P134S05.range520_11
        GP079P134S05.range520_12))
        (Slice.join 81023
        (Slice.join 80973
        GP079P134S05.range520_13
        GP079P134S05.range520_14)
        (Slice.join 81085
        GP079P134S05.range520_15
        (Slice.join 81173
        GP079P134S06.range520_16
        GP079P134S06.range520_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P134Done
