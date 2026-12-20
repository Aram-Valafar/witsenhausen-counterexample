import Discharge.ShapeCert.Income.GP031P084S00
import Discharge.ShapeCert.Income.GP031P084S01
import Discharge.ShapeCert.Income.GP031P084S02
import Discharge.ShapeCert.Income.GP031P084S03
import Discharge.ShapeCert.Income.GP031P084S04
import Discharge.ShapeCert.Income.GP031P084S05
import Discharge.ShapeCert.Income.GP031P084S06
import Discharge.ShapeCert.Income.GP031P084S07
import Discharge.ShapeCert.Income.GP031P084S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P084Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 31 84 :=
    GP031P084S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 84 :=
    (Slice.join 31579
        (Slice.join 31399
        (Slice.join 31315
        (Slice.join 31259
        GP031P084S00.range310_0
        (Slice.join 31287
        GP031P084S00.range310_1
        GP031P084S00.range310_2))
        (Slice.join 31343
        GP031P084S00.range310_3
        (Slice.join 31371
        GP031P084S00.range310_4
        GP031P084S01.range310_5)))
        (Slice.join 31483
        (Slice.join 31427
        GP031P084S01.range310_6
        (Slice.join 31455
        GP031P084S01.range310_7
        GP031P084S01.range310_8))
        (Slice.join 31515
        GP031P084S01.range310_9
        (Slice.join 31547
        GP031P084S02.range310_10
        GP031P084S02.range310_11))))
        (Slice.join 31807
        (Slice.join 31683
        (Slice.join 31611
        GP031P084S02.range310_12
        (Slice.join 31647
        GP031P084S02.range310_13
        GP031P084S02.range310_14))
        (Slice.join 31723
        GP031P084S03.range310_15
        (Slice.join 31763
        GP031P084S03.range310_16
        GP031P084S03.range310_17)))
        (Slice.join 31963
        (Slice.join 31855
        GP031P084S03.range310_18
        (Slice.join 31907
        GP031P084S03.range310_19
        GP031P084S04.range310_20))
        (Slice.join 32103
        (Slice.join 32027
        GP031P084S04.range310_21
        GP031P084S04.range310_22)
        (Slice.join 32203
        GP031P084S04.range310_23
        GP031P084S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 31 84 :=
    (Slice.join 31563
        (Slice.join 31375
        (Slice.join 31303
        (Slice.join 31267
        GP031P084S04.range410_0
        GP031P084S05.range410_1)
        (Slice.join 31339
        GP031P084S05.range410_2
        GP031P084S05.range410_3))
        (Slice.join 31447
        (Slice.join 31411
        GP031P084S05.range410_4
        GP031P084S05.range410_5)
        (Slice.join 31483
        GP031P084S06.range410_6
        (Slice.join 31523
        GP031P084S06.range410_7
        GP031P084S06.range410_8))))
        (Slice.join 31763
        (Slice.join 31655
        (Slice.join 31607
        GP031P084S06.range410_9
        GP031P084S06.range410_10)
        (Slice.join 31707
        GP031P084S07.range410_11
        GP031P084S07.range410_12))
        (Slice.join 31903
        (Slice.join 31827
        GP031P084S07.range410_13
        GP031P084S07.range410_14)
        (Slice.join 32003
        GP031P084S07.range410_15
        (Slice.join 32207
        GP031P084S07.range410_16
        GP031P084S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P084Done
