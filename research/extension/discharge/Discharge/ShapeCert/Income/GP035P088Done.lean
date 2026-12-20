import Discharge.ShapeCert.Income.GP035P088S00
import Discharge.ShapeCert.Income.GP035P088S01
import Discharge.ShapeCert.Income.GP035P088S02
import Discharge.ShapeCert.Income.GP035P088S03
import Discharge.ShapeCert.Income.GP035P088S04
import Discharge.ShapeCert.Income.GP035P088S05
import Discharge.ShapeCert.Income.GP035P088S06
import Discharge.ShapeCert.Income.GP035P088S07
import Discharge.ShapeCert.Income.GP035P088S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P088Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 35 88 :=
    GP035P088S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 88 :=
    (Slice.join 35675
        (Slice.join 35495
        (Slice.join 35411
        (Slice.join 35355
        GP035P088S00.range310_0
        (Slice.join 35383
        GP035P088S00.range310_1
        GP035P088S00.range310_2))
        (Slice.join 35439
        GP035P088S00.range310_3
        (Slice.join 35467
        GP035P088S00.range310_4
        GP035P088S01.range310_5)))
        (Slice.join 35579
        (Slice.join 35523
        GP035P088S01.range310_6
        (Slice.join 35551
        GP035P088S01.range310_7
        GP035P088S01.range310_8))
        (Slice.join 35611
        GP035P088S01.range310_9
        (Slice.join 35643
        GP035P088S02.range310_10
        GP035P088S02.range310_11))))
        (Slice.join 35903
        (Slice.join 35779
        (Slice.join 35707
        GP035P088S02.range310_12
        (Slice.join 35743
        GP035P088S02.range310_13
        GP035P088S02.range310_14))
        (Slice.join 35819
        GP035P088S03.range310_15
        (Slice.join 35859
        GP035P088S03.range310_16
        GP035P088S03.range310_17)))
        (Slice.join 36059
        (Slice.join 35951
        GP035P088S03.range310_18
        (Slice.join 36003
        GP035P088S03.range310_19
        GP035P088S04.range310_20))
        (Slice.join 36199
        (Slice.join 36123
        GP035P088S04.range310_21
        GP035P088S04.range310_22)
        (Slice.join 36299
        GP035P088S04.range310_23
        GP035P088S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 88 :=
    (Slice.join 35659
        (Slice.join 35471
        (Slice.join 35399
        (Slice.join 35363
        GP035P088S04.range410_0
        GP035P088S05.range410_1)
        (Slice.join 35435
        GP035P088S05.range410_2
        GP035P088S05.range410_3))
        (Slice.join 35543
        (Slice.join 35507
        GP035P088S05.range410_4
        GP035P088S05.range410_5)
        (Slice.join 35579
        GP035P088S06.range410_6
        (Slice.join 35619
        GP035P088S06.range410_7
        GP035P088S06.range410_8))))
        (Slice.join 35859
        (Slice.join 35751
        (Slice.join 35703
        GP035P088S06.range410_9
        GP035P088S06.range410_10)
        (Slice.join 35803
        GP035P088S07.range410_11
        GP035P088S07.range410_12))
        (Slice.join 35999
        (Slice.join 35923
        GP035P088S07.range410_13
        GP035P088S07.range410_14)
        (Slice.join 36099
        GP035P088S07.range410_15
        (Slice.join 36303
        GP035P088S07.range410_16
        GP035P088S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P088Done
