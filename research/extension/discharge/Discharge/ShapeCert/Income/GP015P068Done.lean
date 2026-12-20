import Discharge.ShapeCert.Income.GP015P068S00
import Discharge.ShapeCert.Income.GP015P068S01
import Discharge.ShapeCert.Income.GP015P068S02
import Discharge.ShapeCert.Income.GP015P068S03
import Discharge.ShapeCert.Income.GP015P068S04
import Discharge.ShapeCert.Income.GP015P068S05
import Discharge.ShapeCert.Income.GP015P068S06
import Discharge.ShapeCert.Income.GP015P068S07
import Discharge.ShapeCert.Income.GP015P068S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 15 68 :=
    GP015P068S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 15 68 :=
    GP015P068S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 68 :=
    (Slice.join 15195
        (Slice.join 15015
        (Slice.join 14931
        (Slice.join 14875
        GP015P068S00.range310_0
        (Slice.join 14903
        GP015P068S00.range310_1
        GP015P068S00.range310_2))
        (Slice.join 14959
        GP015P068S00.range310_3
        (Slice.join 14987
        GP015P068S01.range310_4
        GP015P068S01.range310_5)))
        (Slice.join 15099
        (Slice.join 15043
        GP015P068S01.range310_6
        (Slice.join 15071
        GP015P068S01.range310_7
        GP015P068S01.range310_8))
        (Slice.join 15131
        GP015P068S02.range310_9
        (Slice.join 15163
        GP015P068S02.range310_10
        GP015P068S02.range310_11))))
        (Slice.join 15423
        (Slice.join 15299
        (Slice.join 15227
        GP015P068S02.range310_12
        (Slice.join 15263
        GP015P068S02.range310_13
        GP015P068S03.range310_14))
        (Slice.join 15339
        GP015P068S03.range310_15
        (Slice.join 15379
        GP015P068S03.range310_16
        GP015P068S03.range310_17)))
        (Slice.join 15579
        (Slice.join 15471
        GP015P068S03.range310_18
        (Slice.join 15523
        GP015P068S04.range310_19
        GP015P068S04.range310_20))
        (Slice.join 15719
        (Slice.join 15643
        GP015P068S04.range310_21
        GP015P068S04.range310_22)
        (Slice.join 15819
        GP015P068S04.range310_23
        GP015P068S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 15 68 :=
    (Slice.join 15179
        (Slice.join 14991
        (Slice.join 14919
        (Slice.join 14883
        GP015P068S05.range410_0
        GP015P068S05.range410_1)
        (Slice.join 14955
        GP015P068S05.range410_2
        GP015P068S05.range410_3))
        (Slice.join 15063
        (Slice.join 15027
        GP015P068S05.range410_4
        GP015P068S06.range410_5)
        (Slice.join 15099
        GP015P068S06.range410_6
        (Slice.join 15139
        GP015P068S06.range410_7
        GP015P068S06.range410_8))))
        (Slice.join 15379
        (Slice.join 15271
        (Slice.join 15223
        GP015P068S06.range410_9
        GP015P068S07.range410_10)
        (Slice.join 15323
        GP015P068S07.range410_11
        GP015P068S07.range410_12))
        (Slice.join 15519
        (Slice.join 15443
        GP015P068S07.range410_13
        GP015P068S07.range410_14)
        (Slice.join 15619
        GP015P068S07.range410_15
        (Slice.join 15823
        GP015P068S08.range410_16
        GP015P068S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P068Done
