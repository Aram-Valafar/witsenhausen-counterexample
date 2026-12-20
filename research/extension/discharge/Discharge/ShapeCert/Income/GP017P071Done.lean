import Discharge.ShapeCert.Income.GP017P071S00
import Discharge.ShapeCert.Income.GP017P071S01
import Discharge.ShapeCert.Income.GP017P071S02
import Discharge.ShapeCert.Income.GP017P071S03
import Discharge.ShapeCert.Income.GP017P071S04
import Discharge.ShapeCert.Income.GP017P071S05
import Discharge.ShapeCert.Income.GP017P071S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P071Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 17 71 :=
    GP017P071S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 17 71 :=
    GP017P071S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 71 :=
    (Slice.join 17595
        (Slice.join 17371
        (Slice.join 17175
        (Slice.join 17075
        GP017P071S00.range310_0
        GP017P071S00.range310_1)
        (Slice.join 17251
        GP017P071S00.range310_2
        (Slice.join 17315
        GP017P071S00.range310_3
        GP017P071S00.range310_4)))
        (Slice.join 17471
        (Slice.join 17423
        GP017P071S01.range310_5
        GP017P071S01.range310_6)
        (Slice.join 17515
        GP017P071S01.range310_7
        (Slice.join 17555
        GP017P071S01.range310_8
        GP017P071S01.range310_9))))
        (Slice.join 17763
        (Slice.join 17667
        (Slice.join 17631
        GP017P071S02.range310_10
        GP017P071S02.range310_11)
        (Slice.join 17699
        GP017P071S02.range310_12
        (Slice.join 17731
        GP017P071S02.range310_13
        GP017P071S02.range310_14)))
        (Slice.join 17851
        (Slice.join 17795
        GP017P071S03.range310_15
        (Slice.join 17823
        GP017P071S03.range310_16
        GP017P071S03.range310_17))
        (Slice.join 17879
        GP017P071S03.range310_18
        (Slice.join 17907
        GP017P071S03.range310_19
        GP017P071S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 71 :=
    (Slice.join 17679
        (Slice.join 17507
        (Slice.join 17327
        GP017P071S04.range410_0
        (Slice.join 17427
        GP017P071S04.range410_1
        GP017P071S04.range410_2))
        (Slice.join 17571
        GP017P071S04.range410_3
        (Slice.join 17627
        GP017P071S04.range410_4
        GP017P071S05.range410_5)))
        (Slice.join 17811
        (Slice.join 17727
        GP017P071S05.range410_6
        (Slice.join 17771
        GP017P071S05.range410_7
        GP017P071S05.range410_8))
        (Slice.join 17851
        GP017P071S05.range410_9
        (Slice.join 17887
        GP017P071S06.range410_10
        GP017P071S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P071Done
