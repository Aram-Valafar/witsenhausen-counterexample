import Discharge.ShapeCert.Income.GP033P086S00
import Discharge.ShapeCert.Income.GP033P086S01
import Discharge.ShapeCert.Income.GP033P086S02
import Discharge.ShapeCert.Income.GP033P086S03
import Discharge.ShapeCert.Income.GP033P086S04
import Discharge.ShapeCert.Income.GP033P086S05
import Discharge.ShapeCert.Income.GP033P086S06
import Discharge.ShapeCert.Income.GP033P086S07
import Discharge.ShapeCert.Income.GP033P086S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 33 86 :=
    GP033P086S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 86 :=
    (Slice.join 33627
        (Slice.join 33447
        (Slice.join 33363
        (Slice.join 33307
        GP033P086S00.range310_0
        (Slice.join 33335
        GP033P086S00.range310_1
        GP033P086S00.range310_2))
        (Slice.join 33391
        GP033P086S00.range310_3
        (Slice.join 33419
        GP033P086S00.range310_4
        GP033P086S01.range310_5)))
        (Slice.join 33531
        (Slice.join 33475
        GP033P086S01.range310_6
        (Slice.join 33503
        GP033P086S01.range310_7
        GP033P086S01.range310_8))
        (Slice.join 33563
        GP033P086S01.range310_9
        (Slice.join 33595
        GP033P086S02.range310_10
        GP033P086S02.range310_11))))
        (Slice.join 33855
        (Slice.join 33731
        (Slice.join 33659
        GP033P086S02.range310_12
        (Slice.join 33695
        GP033P086S02.range310_13
        GP033P086S02.range310_14))
        (Slice.join 33771
        GP033P086S03.range310_15
        (Slice.join 33811
        GP033P086S03.range310_16
        GP033P086S03.range310_17)))
        (Slice.join 34011
        (Slice.join 33903
        GP033P086S03.range310_18
        (Slice.join 33955
        GP033P086S03.range310_19
        GP033P086S04.range310_20))
        (Slice.join 34151
        (Slice.join 34075
        GP033P086S04.range310_21
        GP033P086S04.range310_22)
        (Slice.join 34251
        GP033P086S04.range310_23
        GP033P086S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 86 :=
    (Slice.join 33611
        (Slice.join 33423
        (Slice.join 33351
        (Slice.join 33315
        GP033P086S04.range410_0
        GP033P086S05.range410_1)
        (Slice.join 33387
        GP033P086S05.range410_2
        GP033P086S05.range410_3))
        (Slice.join 33495
        (Slice.join 33459
        GP033P086S05.range410_4
        GP033P086S05.range410_5)
        (Slice.join 33531
        GP033P086S06.range410_6
        (Slice.join 33571
        GP033P086S06.range410_7
        GP033P086S06.range410_8))))
        (Slice.join 33811
        (Slice.join 33703
        (Slice.join 33655
        GP033P086S06.range410_9
        GP033P086S06.range410_10)
        (Slice.join 33755
        GP033P086S07.range410_11
        GP033P086S07.range410_12))
        (Slice.join 33951
        (Slice.join 33875
        GP033P086S07.range410_13
        GP033P086S07.range410_14)
        (Slice.join 34051
        GP033P086S07.range410_15
        (Slice.join 34255
        GP033P086S07.range410_16
        GP033P086S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P086Done
