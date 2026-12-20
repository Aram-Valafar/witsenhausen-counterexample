import Discharge.ShapeCert.Income.GP018P072S00
import Discharge.ShapeCert.Income.GP018P072S01
import Discharge.ShapeCert.Income.GP018P072S02
import Discharge.ShapeCert.Income.GP018P072S03
import Discharge.ShapeCert.Income.GP018P072S04
import Discharge.ShapeCert.Income.GP018P072S05
import Discharge.ShapeCert.Income.GP018P072S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P072Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 18 72 :=
    GP018P072S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 18 72 :=
    GP018P072S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 18 72 :=
    (Slice.join 18619
        (Slice.join 18395
        (Slice.join 18199
        (Slice.join 18099
        GP018P072S00.range310_0
        GP018P072S00.range310_1)
        (Slice.join 18275
        GP018P072S00.range310_2
        (Slice.join 18339
        GP018P072S00.range310_3
        GP018P072S00.range310_4)))
        (Slice.join 18495
        (Slice.join 18447
        GP018P072S01.range310_5
        GP018P072S01.range310_6)
        (Slice.join 18539
        GP018P072S01.range310_7
        (Slice.join 18579
        GP018P072S01.range310_8
        GP018P072S01.range310_9))))
        (Slice.join 18787
        (Slice.join 18691
        (Slice.join 18655
        GP018P072S02.range310_10
        GP018P072S02.range310_11)
        (Slice.join 18723
        GP018P072S02.range310_12
        (Slice.join 18755
        GP018P072S02.range310_13
        GP018P072S02.range310_14)))
        (Slice.join 18875
        (Slice.join 18819
        GP018P072S03.range310_15
        (Slice.join 18847
        GP018P072S03.range310_16
        GP018P072S03.range310_17))
        (Slice.join 18903
        GP018P072S03.range310_18
        (Slice.join 18931
        GP018P072S03.range310_19
        GP018P072S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 18 72 :=
    (Slice.join 18703
        (Slice.join 18531
        (Slice.join 18351
        GP018P072S04.range410_0
        (Slice.join 18451
        GP018P072S04.range410_1
        GP018P072S04.range410_2))
        (Slice.join 18595
        GP018P072S04.range410_3
        (Slice.join 18651
        GP018P072S04.range410_4
        GP018P072S05.range410_5)))
        (Slice.join 18835
        (Slice.join 18751
        GP018P072S05.range410_6
        (Slice.join 18795
        GP018P072S05.range410_7
        GP018P072S05.range410_8))
        (Slice.join 18875
        GP018P072S05.range410_9
        (Slice.join 18911
        GP018P072S06.range410_10
        GP018P072S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP018P072Done
