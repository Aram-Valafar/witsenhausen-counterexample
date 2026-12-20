import Discharge.ShapeCert.Income.GP034P087S00
import Discharge.ShapeCert.Income.GP034P087S01
import Discharge.ShapeCert.Income.GP034P087S02
import Discharge.ShapeCert.Income.GP034P087S03
import Discharge.ShapeCert.Income.GP034P087S04
import Discharge.ShapeCert.Income.GP034P087S05
import Discharge.ShapeCert.Income.GP034P087S06
import Discharge.ShapeCert.Income.GP034P087S07
import Discharge.ShapeCert.Income.GP034P087S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 34 87 :=
    GP034P087S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 87 :=
    (Slice.join 34651
        (Slice.join 34471
        (Slice.join 34387
        (Slice.join 34331
        GP034P087S00.range310_0
        (Slice.join 34359
        GP034P087S00.range310_1
        GP034P087S00.range310_2))
        (Slice.join 34415
        GP034P087S00.range310_3
        (Slice.join 34443
        GP034P087S00.range310_4
        GP034P087S01.range310_5)))
        (Slice.join 34555
        (Slice.join 34499
        GP034P087S01.range310_6
        (Slice.join 34527
        GP034P087S01.range310_7
        GP034P087S01.range310_8))
        (Slice.join 34587
        GP034P087S01.range310_9
        (Slice.join 34619
        GP034P087S02.range310_10
        GP034P087S02.range310_11))))
        (Slice.join 34879
        (Slice.join 34755
        (Slice.join 34683
        GP034P087S02.range310_12
        (Slice.join 34719
        GP034P087S02.range310_13
        GP034P087S02.range310_14))
        (Slice.join 34795
        GP034P087S03.range310_15
        (Slice.join 34835
        GP034P087S03.range310_16
        GP034P087S03.range310_17)))
        (Slice.join 35035
        (Slice.join 34927
        GP034P087S03.range310_18
        (Slice.join 34979
        GP034P087S03.range310_19
        GP034P087S04.range310_20))
        (Slice.join 35175
        (Slice.join 35099
        GP034P087S04.range310_21
        GP034P087S04.range310_22)
        (Slice.join 35275
        GP034P087S04.range310_23
        GP034P087S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 87 :=
    (Slice.join 34635
        (Slice.join 34447
        (Slice.join 34375
        (Slice.join 34339
        GP034P087S04.range410_0
        GP034P087S05.range410_1)
        (Slice.join 34411
        GP034P087S05.range410_2
        GP034P087S05.range410_3))
        (Slice.join 34519
        (Slice.join 34483
        GP034P087S05.range410_4
        GP034P087S05.range410_5)
        (Slice.join 34555
        GP034P087S06.range410_6
        (Slice.join 34595
        GP034P087S06.range410_7
        GP034P087S06.range410_8))))
        (Slice.join 34835
        (Slice.join 34727
        (Slice.join 34679
        GP034P087S06.range410_9
        GP034P087S06.range410_10)
        (Slice.join 34779
        GP034P087S07.range410_11
        GP034P087S07.range410_12))
        (Slice.join 34975
        (Slice.join 34899
        GP034P087S07.range410_13
        GP034P087S07.range410_14)
        (Slice.join 35075
        GP034P087S07.range410_15
        (Slice.join 35279
        GP034P087S07.range410_16
        GP034P087S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P087Done
