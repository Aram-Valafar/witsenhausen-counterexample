import Discharge.ShapeCert.Income.GP022P075S00
import Discharge.ShapeCert.Income.GP022P075S01
import Discharge.ShapeCert.Income.GP022P075S02
import Discharge.ShapeCert.Income.GP022P075S03
import Discharge.ShapeCert.Income.GP022P075S04
import Discharge.ShapeCert.Income.GP022P075S05
import Discharge.ShapeCert.Income.GP022P075S06
import Discharge.ShapeCert.Income.GP022P075S07
import Discharge.ShapeCert.Income.GP022P075S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P075Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 22 75 :=
    GP022P075S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 75 :=
    (Slice.join 22363
        (Slice.join 22183
        (Slice.join 22099
        (Slice.join 22043
        GP022P075S00.range310_0
        (Slice.join 22071
        GP022P075S00.range310_1
        GP022P075S00.range310_2))
        (Slice.join 22127
        GP022P075S00.range310_3
        (Slice.join 22155
        GP022P075S00.range310_4
        GP022P075S01.range310_5)))
        (Slice.join 22267
        (Slice.join 22211
        GP022P075S01.range310_6
        (Slice.join 22239
        GP022P075S01.range310_7
        GP022P075S01.range310_8))
        (Slice.join 22299
        GP022P075S01.range310_9
        (Slice.join 22331
        GP022P075S02.range310_10
        GP022P075S02.range310_11))))
        (Slice.join 22591
        (Slice.join 22467
        (Slice.join 22395
        GP022P075S02.range310_12
        (Slice.join 22431
        GP022P075S02.range310_13
        GP022P075S02.range310_14))
        (Slice.join 22507
        GP022P075S03.range310_15
        (Slice.join 22547
        GP022P075S03.range310_16
        GP022P075S03.range310_17)))
        (Slice.join 22747
        (Slice.join 22639
        GP022P075S03.range310_18
        (Slice.join 22691
        GP022P075S03.range310_19
        GP022P075S04.range310_20))
        (Slice.join 22887
        (Slice.join 22811
        GP022P075S04.range310_21
        GP022P075S04.range310_22)
        (Slice.join 22987
        GP022P075S04.range310_23
        GP022P075S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 22 75 :=
    (Slice.join 22347
        (Slice.join 22159
        (Slice.join 22087
        (Slice.join 22051
        GP022P075S04.range410_0
        GP022P075S05.range410_1)
        (Slice.join 22123
        GP022P075S05.range410_2
        GP022P075S05.range410_3))
        (Slice.join 22231
        (Slice.join 22195
        GP022P075S05.range410_4
        GP022P075S05.range410_5)
        (Slice.join 22267
        GP022P075S06.range410_6
        (Slice.join 22307
        GP022P075S06.range410_7
        GP022P075S06.range410_8))))
        (Slice.join 22547
        (Slice.join 22439
        (Slice.join 22391
        GP022P075S06.range410_9
        GP022P075S06.range410_10)
        (Slice.join 22491
        GP022P075S07.range410_11
        GP022P075S07.range410_12))
        (Slice.join 22687
        (Slice.join 22611
        GP022P075S07.range410_13
        GP022P075S07.range410_14)
        (Slice.join 22787
        GP022P075S07.range410_15
        (Slice.join 22991
        GP022P075S07.range410_16
        GP022P075S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P075Done
