import Discharge.ShapeCert.Income.GP021P075S00
import Discharge.ShapeCert.Income.GP021P075S01
import Discharge.ShapeCert.Income.GP021P075S02
import Discharge.ShapeCert.Income.GP021P075S03
import Discharge.ShapeCert.Income.GP021P075S04
import Discharge.ShapeCert.Income.GP021P075S05
import Discharge.ShapeCert.Income.GP021P075S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P075Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 21 75 :=
    GP021P075S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 75 :=
    (Slice.join 21691
        (Slice.join 21467
        (Slice.join 21271
        (Slice.join 21171
        GP021P075S00.range310_0
        GP021P075S00.range310_1)
        (Slice.join 21347
        GP021P075S00.range310_2
        (Slice.join 21411
        GP021P075S00.range310_3
        GP021P075S00.range310_4)))
        (Slice.join 21567
        (Slice.join 21519
        GP021P075S01.range310_5
        GP021P075S01.range310_6)
        (Slice.join 21611
        GP021P075S01.range310_7
        (Slice.join 21651
        GP021P075S01.range310_8
        GP021P075S01.range310_9))))
        (Slice.join 21859
        (Slice.join 21763
        (Slice.join 21727
        GP021P075S02.range310_10
        GP021P075S02.range310_11)
        (Slice.join 21795
        GP021P075S02.range310_12
        (Slice.join 21827
        GP021P075S02.range310_13
        GP021P075S02.range310_14)))
        (Slice.join 21947
        (Slice.join 21891
        GP021P075S03.range310_15
        (Slice.join 21919
        GP021P075S03.range310_16
        GP021P075S03.range310_17))
        (Slice.join 21975
        GP021P075S03.range310_18
        (Slice.join 22003
        GP021P075S03.range310_19
        GP021P075S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 75 :=
    (Slice.join 21775
        (Slice.join 21603
        (Slice.join 21423
        GP021P075S04.range410_0
        (Slice.join 21523
        GP021P075S04.range410_1
        GP021P075S04.range410_2))
        (Slice.join 21667
        GP021P075S04.range410_3
        (Slice.join 21723
        GP021P075S04.range410_4
        GP021P075S05.range410_5)))
        (Slice.join 21907
        (Slice.join 21823
        GP021P075S05.range410_6
        (Slice.join 21867
        GP021P075S05.range410_7
        GP021P075S05.range410_8))
        (Slice.join 21947
        GP021P075S05.range410_9
        (Slice.join 21983
        GP021P075S06.range410_10
        GP021P075S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P075Done
