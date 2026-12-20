import Discharge.ShapeCert.Income.GP020P073S00
import Discharge.ShapeCert.Income.GP020P073S01
import Discharge.ShapeCert.Income.GP020P073S02
import Discharge.ShapeCert.Income.GP020P073S03
import Discharge.ShapeCert.Income.GP020P073S04
import Discharge.ShapeCert.Income.GP020P073S05
import Discharge.ShapeCert.Income.GP020P073S06
import Discharge.ShapeCert.Income.GP020P073S07
import Discharge.ShapeCert.Income.GP020P073S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 20 73 :=
    GP020P073S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 20 73 :=
    GP020P073S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 73 :=
    (Slice.join 20315
        (Slice.join 20135
        (Slice.join 20051
        (Slice.join 19995
        GP020P073S00.range310_0
        (Slice.join 20023
        GP020P073S00.range310_1
        GP020P073S00.range310_2))
        (Slice.join 20079
        GP020P073S00.range310_3
        (Slice.join 20107
        GP020P073S00.range310_4
        GP020P073S01.range310_5)))
        (Slice.join 20219
        (Slice.join 20163
        GP020P073S01.range310_6
        (Slice.join 20191
        GP020P073S01.range310_7
        GP020P073S01.range310_8))
        (Slice.join 20251
        GP020P073S01.range310_9
        (Slice.join 20283
        GP020P073S02.range310_10
        GP020P073S02.range310_11))))
        (Slice.join 20543
        (Slice.join 20419
        (Slice.join 20347
        GP020P073S02.range310_12
        (Slice.join 20383
        GP020P073S02.range310_13
        GP020P073S02.range310_14))
        (Slice.join 20459
        GP020P073S03.range310_15
        (Slice.join 20499
        GP020P073S03.range310_16
        GP020P073S03.range310_17)))
        (Slice.join 20699
        (Slice.join 20591
        GP020P073S03.range310_18
        (Slice.join 20643
        GP020P073S03.range310_19
        GP020P073S04.range310_20))
        (Slice.join 20839
        (Slice.join 20763
        GP020P073S04.range310_21
        GP020P073S04.range310_22)
        (Slice.join 20939
        GP020P073S04.range310_23
        GP020P073S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 73 :=
    (Slice.join 20299
        (Slice.join 20111
        (Slice.join 20039
        (Slice.join 20003
        GP020P073S04.range410_0
        GP020P073S05.range410_1)
        (Slice.join 20075
        GP020P073S05.range410_2
        GP020P073S05.range410_3))
        (Slice.join 20183
        (Slice.join 20147
        GP020P073S05.range410_4
        GP020P073S05.range410_5)
        (Slice.join 20219
        GP020P073S06.range410_6
        (Slice.join 20259
        GP020P073S06.range410_7
        GP020P073S06.range410_8))))
        (Slice.join 20499
        (Slice.join 20391
        (Slice.join 20343
        GP020P073S06.range410_9
        GP020P073S06.range410_10)
        (Slice.join 20443
        GP020P073S07.range410_11
        GP020P073S07.range410_12))
        (Slice.join 20639
        (Slice.join 20563
        GP020P073S07.range410_13
        GP020P073S07.range410_14)
        (Slice.join 20739
        GP020P073S07.range410_15
        (Slice.join 20943
        GP020P073S07.range410_16
        GP020P073S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073Done
