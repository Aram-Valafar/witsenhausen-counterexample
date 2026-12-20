import Discharge.ShapeCert.Income.GP018P071S00
import Discharge.ShapeCert.Income.GP018P071S01
import Discharge.ShapeCert.Income.GP018P071S02
import Discharge.ShapeCert.Income.GP018P071S03
import Discharge.ShapeCert.Income.GP018P071S04
import Discharge.ShapeCert.Income.GP018P071S05
import Discharge.ShapeCert.Income.GP018P071S06
import Discharge.ShapeCert.Income.GP018P071S07
import Discharge.ShapeCert.Income.GP018P071S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 18 71 :=
    GP018P071S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 18 71 :=
    GP018P071S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 71 :=
    (Slice.join 18267
        (Slice.join 18087
        (Slice.join 18003
        (Slice.join 17947
        GP018P071S00.range310_0
        (Slice.join 17975
        GP018P071S00.range310_1
        GP018P071S00.range310_2))
        (Slice.join 18031
        GP018P071S00.range310_3
        (Slice.join 18059
        GP018P071S01.range310_4
        GP018P071S01.range310_5)))
        (Slice.join 18171
        (Slice.join 18115
        GP018P071S01.range310_6
        (Slice.join 18143
        GP018P071S01.range310_7
        GP018P071S01.range310_8))
        (Slice.join 18203
        GP018P071S02.range310_9
        (Slice.join 18235
        GP018P071S02.range310_10
        GP018P071S02.range310_11))))
        (Slice.join 18495
        (Slice.join 18371
        (Slice.join 18299
        GP018P071S02.range310_12
        (Slice.join 18335
        GP018P071S02.range310_13
        GP018P071S03.range310_14))
        (Slice.join 18411
        GP018P071S03.range310_15
        (Slice.join 18451
        GP018P071S03.range310_16
        GP018P071S03.range310_17)))
        (Slice.join 18651
        (Slice.join 18543
        GP018P071S03.range310_18
        (Slice.join 18595
        GP018P071S04.range310_19
        GP018P071S04.range310_20))
        (Slice.join 18791
        (Slice.join 18715
        GP018P071S04.range310_21
        GP018P071S04.range310_22)
        (Slice.join 18891
        GP018P071S04.range310_23
        GP018P071S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 71 :=
    (Slice.join 18251
        (Slice.join 18063
        (Slice.join 17991
        (Slice.join 17955
        GP018P071S05.range410_0
        GP018P071S05.range410_1)
        (Slice.join 18027
        GP018P071S05.range410_2
        GP018P071S05.range410_3))
        (Slice.join 18135
        (Slice.join 18099
        GP018P071S05.range410_4
        GP018P071S06.range410_5)
        (Slice.join 18171
        GP018P071S06.range410_6
        (Slice.join 18211
        GP018P071S06.range410_7
        GP018P071S06.range410_8))))
        (Slice.join 18451
        (Slice.join 18343
        (Slice.join 18295
        GP018P071S06.range410_9
        GP018P071S07.range410_10)
        (Slice.join 18395
        GP018P071S07.range410_11
        GP018P071S07.range410_12))
        (Slice.join 18591
        (Slice.join 18515
        GP018P071S07.range410_13
        GP018P071S07.range410_14)
        (Slice.join 18691
        GP018P071S07.range410_15
        (Slice.join 18895
        GP018P071S08.range410_16
        GP018P071S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P071Done
