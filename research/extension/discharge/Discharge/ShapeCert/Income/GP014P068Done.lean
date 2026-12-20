import Discharge.ShapeCert.Income.GP014P068S00
import Discharge.ShapeCert.Income.GP014P068S01
import Discharge.ShapeCert.Income.GP014P068S02
import Discharge.ShapeCert.Income.GP014P068S03
import Discharge.ShapeCert.Income.GP014P068S04
import Discharge.ShapeCert.Income.GP014P068S05
import Discharge.ShapeCert.Income.GP014P068S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P068Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 14 68 :=
    GP014P068S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 14 68 :=
    GP014P068S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 68 :=
    (Slice.join 14523
        (Slice.join 14299
        (Slice.join 14103
        (Slice.join 14003
        GP014P068S00.range310_0
        GP014P068S00.range310_1)
        (Slice.join 14179
        GP014P068S00.range310_2
        (Slice.join 14243
        GP014P068S00.range310_3
        GP014P068S00.range310_4)))
        (Slice.join 14399
        (Slice.join 14351
        GP014P068S01.range310_5
        GP014P068S01.range310_6)
        (Slice.join 14443
        GP014P068S01.range310_7
        (Slice.join 14483
        GP014P068S01.range310_8
        GP014P068S01.range310_9))))
        (Slice.join 14691
        (Slice.join 14595
        (Slice.join 14559
        GP014P068S02.range310_10
        GP014P068S02.range310_11)
        (Slice.join 14627
        GP014P068S02.range310_12
        (Slice.join 14659
        GP014P068S02.range310_13
        GP014P068S02.range310_14)))
        (Slice.join 14779
        (Slice.join 14723
        GP014P068S03.range310_15
        (Slice.join 14751
        GP014P068S03.range310_16
        GP014P068S03.range310_17))
        (Slice.join 14807
        GP014P068S03.range310_18
        (Slice.join 14835
        GP014P068S03.range310_19
        GP014P068S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 14 68 :=
    (Slice.join 14607
        (Slice.join 14435
        (Slice.join 14259
        GP014P068S04.range410_0
        (Slice.join 14359
        GP014P068S04.range410_1
        GP014P068S04.range410_2))
        (Slice.join 14499
        GP014P068S04.range410_3
        (Slice.join 14555
        GP014P068S04.range410_4
        GP014P068S05.range410_5)))
        (Slice.join 14739
        (Slice.join 14655
        GP014P068S05.range410_6
        (Slice.join 14699
        GP014P068S05.range410_7
        GP014P068S05.range410_8))
        (Slice.join 14779
        GP014P068S05.range410_9
        (Slice.join 14815
        GP014P068S06.range410_10
        GP014P068S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P068Done
