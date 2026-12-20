import Discharge.ShapeCert.Income.GP019P072S00
import Discharge.ShapeCert.Income.GP019P072S01
import Discharge.ShapeCert.Income.GP019P072S02
import Discharge.ShapeCert.Income.GP019P072S03
import Discharge.ShapeCert.Income.GP019P072S04
import Discharge.ShapeCert.Income.GP019P072S05
import Discharge.ShapeCert.Income.GP019P072S06
import Discharge.ShapeCert.Income.GP019P072S07
import Discharge.ShapeCert.Income.GP019P072S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P072Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 19 72 :=
    GP019P072S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 19 72 :=
    GP019P072S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 19 72 :=
    (Slice.join 19291
        (Slice.join 19111
        (Slice.join 19027
        (Slice.join 18971
        GP019P072S00.range310_0
        (Slice.join 18999
        GP019P072S00.range310_1
        GP019P072S00.range310_2))
        (Slice.join 19055
        GP019P072S00.range310_3
        (Slice.join 19083
        GP019P072S01.range310_4
        GP019P072S01.range310_5)))
        (Slice.join 19195
        (Slice.join 19139
        GP019P072S01.range310_6
        (Slice.join 19167
        GP019P072S01.range310_7
        GP019P072S01.range310_8))
        (Slice.join 19227
        GP019P072S02.range310_9
        (Slice.join 19259
        GP019P072S02.range310_10
        GP019P072S02.range310_11))))
        (Slice.join 19519
        (Slice.join 19395
        (Slice.join 19323
        GP019P072S02.range310_12
        (Slice.join 19359
        GP019P072S02.range310_13
        GP019P072S03.range310_14))
        (Slice.join 19435
        GP019P072S03.range310_15
        (Slice.join 19475
        GP019P072S03.range310_16
        GP019P072S03.range310_17)))
        (Slice.join 19675
        (Slice.join 19567
        GP019P072S03.range310_18
        (Slice.join 19619
        GP019P072S04.range310_19
        GP019P072S04.range310_20))
        (Slice.join 19815
        (Slice.join 19739
        GP019P072S04.range310_21
        GP019P072S04.range310_22)
        (Slice.join 19915
        GP019P072S04.range310_23
        GP019P072S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 19 72 :=
    (Slice.join 19275
        (Slice.join 19087
        (Slice.join 19015
        (Slice.join 18979
        GP019P072S05.range410_0
        GP019P072S05.range410_1)
        (Slice.join 19051
        GP019P072S05.range410_2
        GP019P072S05.range410_3))
        (Slice.join 19159
        (Slice.join 19123
        GP019P072S05.range410_4
        GP019P072S06.range410_5)
        (Slice.join 19195
        GP019P072S06.range410_6
        (Slice.join 19235
        GP019P072S06.range410_7
        GP019P072S06.range410_8))))
        (Slice.join 19475
        (Slice.join 19367
        (Slice.join 19319
        GP019P072S06.range410_9
        GP019P072S07.range410_10)
        (Slice.join 19419
        GP019P072S07.range410_11
        GP019P072S07.range410_12))
        (Slice.join 19615
        (Slice.join 19539
        GP019P072S07.range410_13
        GP019P072S07.range410_14)
        (Slice.join 19715
        GP019P072S07.range410_15
        (Slice.join 19919
        GP019P072S08.range410_16
        GP019P072S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP019P072Done
