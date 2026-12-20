import Discharge.ShapeCert.Income.GP038P091S00
import Discharge.ShapeCert.Income.GP038P091S01
import Discharge.ShapeCert.Income.GP038P091S02
import Discharge.ShapeCert.Income.GP038P091S03
import Discharge.ShapeCert.Income.GP038P091S04
import Discharge.ShapeCert.Income.GP038P091S05
import Discharge.ShapeCert.Income.GP038P091S06
import Discharge.ShapeCert.Income.GP038P091S07
import Discharge.ShapeCert.Income.GP038P091S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP038P091Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 38 91 :=
    GP038P091S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 38 91 :=
    (Slice.join 38747
        (Slice.join 38567
        (Slice.join 38483
        (Slice.join 38427
        GP038P091S00.range310_0
        (Slice.join 38455
        GP038P091S00.range310_1
        GP038P091S00.range310_2))
        (Slice.join 38511
        GP038P091S00.range310_3
        (Slice.join 38539
        GP038P091S00.range310_4
        GP038P091S01.range310_5)))
        (Slice.join 38651
        (Slice.join 38595
        GP038P091S01.range310_6
        (Slice.join 38623
        GP038P091S01.range310_7
        GP038P091S01.range310_8))
        (Slice.join 38683
        GP038P091S01.range310_9
        (Slice.join 38715
        GP038P091S02.range310_10
        GP038P091S02.range310_11))))
        (Slice.join 38975
        (Slice.join 38851
        (Slice.join 38779
        GP038P091S02.range310_12
        (Slice.join 38815
        GP038P091S02.range310_13
        GP038P091S02.range310_14))
        (Slice.join 38891
        GP038P091S03.range310_15
        (Slice.join 38931
        GP038P091S03.range310_16
        GP038P091S03.range310_17)))
        (Slice.join 39131
        (Slice.join 39023
        GP038P091S03.range310_18
        (Slice.join 39075
        GP038P091S03.range310_19
        GP038P091S04.range310_20))
        (Slice.join 39271
        (Slice.join 39195
        GP038P091S04.range310_21
        GP038P091S04.range310_22)
        (Slice.join 39371
        GP038P091S04.range310_23
        GP038P091S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 38 91 :=
    (Slice.join 38731
        (Slice.join 38543
        (Slice.join 38471
        (Slice.join 38435
        GP038P091S04.range410_0
        GP038P091S05.range410_1)
        (Slice.join 38507
        GP038P091S05.range410_2
        GP038P091S05.range410_3))
        (Slice.join 38615
        (Slice.join 38579
        GP038P091S05.range410_4
        GP038P091S05.range410_5)
        (Slice.join 38651
        GP038P091S06.range410_6
        (Slice.join 38691
        GP038P091S06.range410_7
        GP038P091S06.range410_8))))
        (Slice.join 38931
        (Slice.join 38823
        (Slice.join 38775
        GP038P091S06.range410_9
        GP038P091S06.range410_10)
        (Slice.join 38875
        GP038P091S07.range410_11
        GP038P091S07.range410_12))
        (Slice.join 39071
        (Slice.join 38995
        GP038P091S07.range410_13
        GP038P091S07.range410_14)
        (Slice.join 39171
        GP038P091S07.range410_15
        (Slice.join 39375
        GP038P091S07.range410_16
        GP038P091S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP038P091Done
