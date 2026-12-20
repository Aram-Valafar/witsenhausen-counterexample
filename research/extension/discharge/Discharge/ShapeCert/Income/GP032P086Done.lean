import Discharge.ShapeCert.Income.GP032P086S00
import Discharge.ShapeCert.Income.GP032P086S01
import Discharge.ShapeCert.Income.GP032P086S02
import Discharge.ShapeCert.Income.GP032P086S03
import Discharge.ShapeCert.Income.GP032P086S04
import Discharge.ShapeCert.Income.GP032P086S05
import Discharge.ShapeCert.Income.GP032P086S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP032P086Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 32 86 :=
    GP032P086S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 32 86 :=
    (Slice.join 32955
        (Slice.join 32731
        (Slice.join 32535
        (Slice.join 32435
        GP032P086S00.range310_0
        GP032P086S00.range310_1)
        (Slice.join 32611
        GP032P086S00.range310_2
        (Slice.join 32675
        GP032P086S00.range310_3
        GP032P086S00.range310_4)))
        (Slice.join 32831
        (Slice.join 32783
        GP032P086S01.range310_5
        GP032P086S01.range310_6)
        (Slice.join 32875
        GP032P086S01.range310_7
        (Slice.join 32915
        GP032P086S01.range310_8
        GP032P086S01.range310_9))))
        (Slice.join 33123
        (Slice.join 33027
        (Slice.join 32991
        GP032P086S02.range310_10
        GP032P086S02.range310_11)
        (Slice.join 33059
        GP032P086S02.range310_12
        (Slice.join 33091
        GP032P086S02.range310_13
        GP032P086S02.range310_14)))
        (Slice.join 33211
        (Slice.join 33155
        GP032P086S03.range310_15
        (Slice.join 33183
        GP032P086S03.range310_16
        GP032P086S03.range310_17))
        (Slice.join 33239
        GP032P086S03.range310_18
        (Slice.join 33267
        GP032P086S03.range310_19
        GP032P086S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 32 86 :=
    (Slice.join 33039
        (Slice.join 32867
        (Slice.join 32687
        GP032P086S04.range410_0
        (Slice.join 32787
        GP032P086S04.range410_1
        GP032P086S04.range410_2))
        (Slice.join 32931
        GP032P086S04.range410_3
        (Slice.join 32987
        GP032P086S04.range410_4
        GP032P086S05.range410_5)))
        (Slice.join 33171
        (Slice.join 33087
        GP032P086S05.range410_6
        (Slice.join 33131
        GP032P086S05.range410_7
        GP032P086S05.range410_8))
        (Slice.join 33211
        GP032P086S05.range410_9
        (Slice.join 33247
        GP032P086S06.range410_10
        GP032P086S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP032P086Done
