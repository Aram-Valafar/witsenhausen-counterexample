import Discharge.ShapeCert.Income.GP078P133S00
import Discharge.ShapeCert.Income.GP078P133S01
import Discharge.ShapeCert.Income.GP078P133S02
import Discharge.ShapeCert.Income.GP078P133S03
import Discharge.ShapeCert.Income.GP078P133S04
import Discharge.ShapeCert.Income.GP078P133S05
import Discharge.ShapeCert.Income.GP078P133S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 78 133 :=
    GP078P133S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 78 133 :=
    GP078P133S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 133 :=
    (Slice.join 79839
        (Slice.join 79599
        (Slice.join 79479
        GP078P133S00.range320_0
        GP078P133S00.range320_1)
        (Slice.join 79719
        GP078P133S00.range320_2
        GP078P133S00.range320_3))
        (Slice.join 80079
        (Slice.join 79959
        GP078P133S00.range320_4
        GP078P133S01.range320_5)
        (Slice.join 80199
        GP078P133S01.range320_6
        (Slice.join 80319
        GP078P133S01.range320_7
        GP078P133S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 133 :=
    (Slice.join 79839
        (Slice.join 79599
        (Slice.join 79479
        GP078P133S01.range420_0
        GP078P133S01.range420_1)
        (Slice.join 79719
        GP078P133S02.range420_2
        GP078P133S02.range420_3))
        (Slice.join 80079
        (Slice.join 79959
        GP078P133S02.range420_4
        GP078P133S02.range420_5)
        (Slice.join 80199
        GP078P133S02.range420_6
        (Slice.join 80319
        GP078P133S03.range420_7
        GP078P133S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 78 133 :=
    (Slice.join 79737
        (Slice.join 79527
        (Slice.join 79443
        (Slice.join 79401
        GP078P133S03.range520_0
        GP078P133S03.range520_1)
        (Slice.join 79485
        GP078P133S03.range520_2
        GP078P133S03.range520_3))
        (Slice.join 79611
        (Slice.join 79569
        GP078P133S04.range520_4
        GP078P133S04.range520_5)
        (Slice.join 79653
        GP078P133S04.range520_6
        (Slice.join 79695
        GP078P133S04.range520_7
        GP078P133S04.range520_8))))
        (Slice.join 79905
        (Slice.join 79821
        (Slice.join 79779
        GP078P133S04.range520_9
        GP078P133S05.range520_10)
        (Slice.join 79863
        GP078P133S05.range520_11
        GP078P133S05.range520_12))
        (Slice.join 79999
        (Slice.join 79949
        GP078P133S05.range520_13
        GP078P133S05.range520_14)
        (Slice.join 80061
        GP078P133S05.range520_15
        (Slice.join 80149
        GP078P133S06.range520_16
        GP078P133S06.range520_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P133Done
