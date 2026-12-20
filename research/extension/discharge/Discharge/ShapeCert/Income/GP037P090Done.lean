import Discharge.ShapeCert.Income.GP037P090S00
import Discharge.ShapeCert.Income.GP037P090S01
import Discharge.ShapeCert.Income.GP037P090S02
import Discharge.ShapeCert.Income.GP037P090S03
import Discharge.ShapeCert.Income.GP037P090S04
import Discharge.ShapeCert.Income.GP037P090S05
import Discharge.ShapeCert.Income.GP037P090S06
import Discharge.ShapeCert.Income.GP037P090S07
import Discharge.ShapeCert.Income.GP037P090S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 37 90 :=
    GP037P090S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 90 :=
    (Slice.join 37723
        (Slice.join 37543
        (Slice.join 37459
        (Slice.join 37403
        GP037P090S00.range310_0
        (Slice.join 37431
        GP037P090S00.range310_1
        GP037P090S00.range310_2))
        (Slice.join 37487
        GP037P090S00.range310_3
        (Slice.join 37515
        GP037P090S00.range310_4
        GP037P090S01.range310_5)))
        (Slice.join 37627
        (Slice.join 37571
        GP037P090S01.range310_6
        (Slice.join 37599
        GP037P090S01.range310_7
        GP037P090S01.range310_8))
        (Slice.join 37659
        GP037P090S01.range310_9
        (Slice.join 37691
        GP037P090S02.range310_10
        GP037P090S02.range310_11))))
        (Slice.join 37951
        (Slice.join 37827
        (Slice.join 37755
        GP037P090S02.range310_12
        (Slice.join 37791
        GP037P090S02.range310_13
        GP037P090S02.range310_14))
        (Slice.join 37867
        GP037P090S03.range310_15
        (Slice.join 37907
        GP037P090S03.range310_16
        GP037P090S03.range310_17)))
        (Slice.join 38107
        (Slice.join 37999
        GP037P090S03.range310_18
        (Slice.join 38051
        GP037P090S03.range310_19
        GP037P090S04.range310_20))
        (Slice.join 38247
        (Slice.join 38171
        GP037P090S04.range310_21
        GP037P090S04.range310_22)
        (Slice.join 38347
        GP037P090S04.range310_23
        GP037P090S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 90 :=
    (Slice.join 37707
        (Slice.join 37519
        (Slice.join 37447
        (Slice.join 37411
        GP037P090S04.range410_0
        GP037P090S05.range410_1)
        (Slice.join 37483
        GP037P090S05.range410_2
        GP037P090S05.range410_3))
        (Slice.join 37591
        (Slice.join 37555
        GP037P090S05.range410_4
        GP037P090S05.range410_5)
        (Slice.join 37627
        GP037P090S06.range410_6
        (Slice.join 37667
        GP037P090S06.range410_7
        GP037P090S06.range410_8))))
        (Slice.join 37907
        (Slice.join 37799
        (Slice.join 37751
        GP037P090S06.range410_9
        GP037P090S06.range410_10)
        (Slice.join 37851
        GP037P090S07.range410_11
        GP037P090S07.range410_12))
        (Slice.join 38047
        (Slice.join 37971
        GP037P090S07.range410_13
        GP037P090S07.range410_14)
        (Slice.join 38147
        GP037P090S07.range410_15
        (Slice.join 38351
        GP037P090S07.range410_16
        GP037P090S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P090Done
