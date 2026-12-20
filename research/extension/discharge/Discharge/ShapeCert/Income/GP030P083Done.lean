import Discharge.ShapeCert.Income.GP030P083S00
import Discharge.ShapeCert.Income.GP030P083S01
import Discharge.ShapeCert.Income.GP030P083S02
import Discharge.ShapeCert.Income.GP030P083S03
import Discharge.ShapeCert.Income.GP030P083S04
import Discharge.ShapeCert.Income.GP030P083S05
import Discharge.ShapeCert.Income.GP030P083S06
import Discharge.ShapeCert.Income.GP030P083S07
import Discharge.ShapeCert.Income.GP030P083S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P083Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 30 83 :=
    GP030P083S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 83 :=
    (Slice.join 30555
        (Slice.join 30375
        (Slice.join 30291
        (Slice.join 30235
        GP030P083S00.range310_0
        (Slice.join 30263
        GP030P083S00.range310_1
        GP030P083S00.range310_2))
        (Slice.join 30319
        GP030P083S00.range310_3
        (Slice.join 30347
        GP030P083S00.range310_4
        GP030P083S01.range310_5)))
        (Slice.join 30459
        (Slice.join 30403
        GP030P083S01.range310_6
        (Slice.join 30431
        GP030P083S01.range310_7
        GP030P083S01.range310_8))
        (Slice.join 30491
        GP030P083S01.range310_9
        (Slice.join 30523
        GP030P083S02.range310_10
        GP030P083S02.range310_11))))
        (Slice.join 30783
        (Slice.join 30659
        (Slice.join 30587
        GP030P083S02.range310_12
        (Slice.join 30623
        GP030P083S02.range310_13
        GP030P083S02.range310_14))
        (Slice.join 30699
        GP030P083S03.range310_15
        (Slice.join 30739
        GP030P083S03.range310_16
        GP030P083S03.range310_17)))
        (Slice.join 30939
        (Slice.join 30831
        GP030P083S03.range310_18
        (Slice.join 30883
        GP030P083S03.range310_19
        GP030P083S04.range310_20))
        (Slice.join 31079
        (Slice.join 31003
        GP030P083S04.range310_21
        GP030P083S04.range310_22)
        (Slice.join 31179
        GP030P083S04.range310_23
        GP030P083S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 :=
    (Slice.join 30539
        (Slice.join 30351
        (Slice.join 30279
        (Slice.join 30243
        GP030P083S04.range410_0
        GP030P083S05.range410_1)
        (Slice.join 30315
        GP030P083S05.range410_2
        GP030P083S05.range410_3))
        (Slice.join 30423
        (Slice.join 30387
        GP030P083S05.range410_4
        GP030P083S05.range410_5)
        (Slice.join 30459
        GP030P083S06.range410_6
        (Slice.join 30499
        GP030P083S06.range410_7
        GP030P083S06.range410_8))))
        (Slice.join 30739
        (Slice.join 30631
        (Slice.join 30583
        GP030P083S06.range410_9
        GP030P083S06.range410_10)
        (Slice.join 30683
        GP030P083S07.range410_11
        GP030P083S07.range410_12))
        (Slice.join 30879
        (Slice.join 30803
        GP030P083S07.range410_13
        GP030P083S07.range410_14)
        (Slice.join 30979
        GP030P083S07.range410_15
        (Slice.join 31183
        GP030P083S07.range410_16
        GP030P083S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P083Done
