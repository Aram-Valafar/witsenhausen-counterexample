import Discharge.ShapeCert.Income.GP019P073S00
import Discharge.ShapeCert.Income.GP019P073S01
import Discharge.ShapeCert.Income.GP019P073S02
import Discharge.ShapeCert.Income.GP019P073S03
import Discharge.ShapeCert.Income.GP019P073S04
import Discharge.ShapeCert.Income.GP019P073S05
import Discharge.ShapeCert.Income.GP019P073S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P073Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 19 73 :=
    GP019P073S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 19 73 :=
    GP019P073S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 73 :=
    (Slice.join 19643
        (Slice.join 19419
        (Slice.join 19223
        (Slice.join 19123
        GP019P073S00.range310_0
        GP019P073S00.range310_1)
        (Slice.join 19299
        GP019P073S00.range310_2
        (Slice.join 19363
        GP019P073S00.range310_3
        GP019P073S00.range310_4)))
        (Slice.join 19519
        (Slice.join 19471
        GP019P073S01.range310_5
        GP019P073S01.range310_6)
        (Slice.join 19563
        GP019P073S01.range310_7
        (Slice.join 19603
        GP019P073S01.range310_8
        GP019P073S01.range310_9))))
        (Slice.join 19811
        (Slice.join 19715
        (Slice.join 19679
        GP019P073S02.range310_10
        GP019P073S02.range310_11)
        (Slice.join 19747
        GP019P073S02.range310_12
        (Slice.join 19779
        GP019P073S02.range310_13
        GP019P073S02.range310_14)))
        (Slice.join 19899
        (Slice.join 19843
        GP019P073S03.range310_15
        (Slice.join 19871
        GP019P073S03.range310_16
        GP019P073S03.range310_17))
        (Slice.join 19927
        GP019P073S03.range310_18
        (Slice.join 19955
        GP019P073S03.range310_19
        GP019P073S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 19 73 :=
    (Slice.join 19727
        (Slice.join 19555
        (Slice.join 19375
        GP019P073S04.range410_0
        (Slice.join 19475
        GP019P073S04.range410_1
        GP019P073S04.range410_2))
        (Slice.join 19619
        GP019P073S04.range410_3
        (Slice.join 19675
        GP019P073S04.range410_4
        GP019P073S05.range410_5)))
        (Slice.join 19859
        (Slice.join 19775
        GP019P073S05.range410_6
        (Slice.join 19819
        GP019P073S05.range410_7
        GP019P073S05.range410_8))
        (Slice.join 19899
        GP019P073S05.range410_9
        (Slice.join 19935
        GP019P073S06.range410_10
        GP019P073S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P073Done
