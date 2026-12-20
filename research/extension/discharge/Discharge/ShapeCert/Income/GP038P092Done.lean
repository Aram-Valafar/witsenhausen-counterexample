import Discharge.ShapeCert.Income.GP038P092S00
import Discharge.ShapeCert.Income.GP038P092S01
import Discharge.ShapeCert.Income.GP038P092S02
import Discharge.ShapeCert.Income.GP038P092S03
import Discharge.ShapeCert.Income.GP038P092S04
import Discharge.ShapeCert.Income.GP038P092S05
import Discharge.ShapeCert.Income.GP038P092S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP038P092Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 38 92 :=
    GP038P092S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 38 92 :=
    (Slice.join 39099
        (Slice.join 38875
        (Slice.join 38679
        (Slice.join 38579
        GP038P092S00.range310_0
        GP038P092S00.range310_1)
        (Slice.join 38755
        GP038P092S00.range310_2
        (Slice.join 38819
        GP038P092S00.range310_3
        GP038P092S00.range310_4)))
        (Slice.join 38975
        (Slice.join 38927
        GP038P092S01.range310_5
        GP038P092S01.range310_6)
        (Slice.join 39019
        GP038P092S01.range310_7
        (Slice.join 39059
        GP038P092S01.range310_8
        GP038P092S01.range310_9))))
        (Slice.join 39267
        (Slice.join 39171
        (Slice.join 39135
        GP038P092S02.range310_10
        GP038P092S02.range310_11)
        (Slice.join 39203
        GP038P092S02.range310_12
        (Slice.join 39235
        GP038P092S02.range310_13
        GP038P092S02.range310_14)))
        (Slice.join 39355
        (Slice.join 39299
        GP038P092S03.range310_15
        (Slice.join 39327
        GP038P092S03.range310_16
        GP038P092S03.range310_17))
        (Slice.join 39383
        GP038P092S03.range310_18
        (Slice.join 39411
        GP038P092S03.range310_19
        GP038P092S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 92 :=
    (Slice.join 39183
        (Slice.join 39011
        (Slice.join 38831
        GP038P092S04.range410_0
        (Slice.join 38931
        GP038P092S04.range410_1
        GP038P092S04.range410_2))
        (Slice.join 39075
        GP038P092S04.range410_3
        (Slice.join 39131
        GP038P092S04.range410_4
        GP038P092S05.range410_5)))
        (Slice.join 39315
        (Slice.join 39231
        GP038P092S05.range410_6
        (Slice.join 39275
        GP038P092S05.range410_7
        GP038P092S05.range410_8))
        (Slice.join 39355
        GP038P092S05.range410_9
        (Slice.join 39391
        GP038P092S06.range410_10
        GP038P092S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP038P092Done
