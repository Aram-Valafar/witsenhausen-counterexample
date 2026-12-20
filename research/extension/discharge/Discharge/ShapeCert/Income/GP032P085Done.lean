import Discharge.ShapeCert.Income.GP032P085S00
import Discharge.ShapeCert.Income.GP032P085S01
import Discharge.ShapeCert.Income.GP032P085S02
import Discharge.ShapeCert.Income.GP032P085S03
import Discharge.ShapeCert.Income.GP032P085S04
import Discharge.ShapeCert.Income.GP032P085S05
import Discharge.ShapeCert.Income.GP032P085S06
import Discharge.ShapeCert.Income.GP032P085S07
import Discharge.ShapeCert.Income.GP032P085S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP032P085Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 32 85 :=
    GP032P085S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 32 85 :=
    (Slice.join 32603
        (Slice.join 32423
        (Slice.join 32339
        (Slice.join 32283
        GP032P085S00.range310_0
        (Slice.join 32311
        GP032P085S00.range310_1
        GP032P085S00.range310_2))
        (Slice.join 32367
        GP032P085S00.range310_3
        (Slice.join 32395
        GP032P085S00.range310_4
        GP032P085S01.range310_5)))
        (Slice.join 32507
        (Slice.join 32451
        GP032P085S01.range310_6
        (Slice.join 32479
        GP032P085S01.range310_7
        GP032P085S01.range310_8))
        (Slice.join 32539
        GP032P085S01.range310_9
        (Slice.join 32571
        GP032P085S02.range310_10
        GP032P085S02.range310_11))))
        (Slice.join 32831
        (Slice.join 32707
        (Slice.join 32635
        GP032P085S02.range310_12
        (Slice.join 32671
        GP032P085S02.range310_13
        GP032P085S02.range310_14))
        (Slice.join 32747
        GP032P085S03.range310_15
        (Slice.join 32787
        GP032P085S03.range310_16
        GP032P085S03.range310_17)))
        (Slice.join 32987
        (Slice.join 32879
        GP032P085S03.range310_18
        (Slice.join 32931
        GP032P085S03.range310_19
        GP032P085S04.range310_20))
        (Slice.join 33127
        (Slice.join 33051
        GP032P085S04.range310_21
        GP032P085S04.range310_22)
        (Slice.join 33227
        GP032P085S04.range310_23
        GP032P085S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 85 :=
    (Slice.join 32587
        (Slice.join 32399
        (Slice.join 32327
        (Slice.join 32291
        GP032P085S04.range410_0
        GP032P085S05.range410_1)
        (Slice.join 32363
        GP032P085S05.range410_2
        GP032P085S05.range410_3))
        (Slice.join 32471
        (Slice.join 32435
        GP032P085S05.range410_4
        GP032P085S05.range410_5)
        (Slice.join 32507
        GP032P085S06.range410_6
        (Slice.join 32547
        GP032P085S06.range410_7
        GP032P085S06.range410_8))))
        (Slice.join 32787
        (Slice.join 32679
        (Slice.join 32631
        GP032P085S06.range410_9
        GP032P085S06.range410_10)
        (Slice.join 32731
        GP032P085S07.range410_11
        GP032P085S07.range410_12))
        (Slice.join 32927
        (Slice.join 32851
        GP032P085S07.range410_13
        GP032P085S07.range410_14)
        (Slice.join 33027
        GP032P085S07.range410_15
        (Slice.join 33231
        GP032P085S07.range410_16
        GP032P085S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP032P085Done
