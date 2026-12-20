import Discharge.ShapeCert.Income.GP016P069S00
import Discharge.ShapeCert.Income.GP016P069S01
import Discharge.ShapeCert.Income.GP016P069S02
import Discharge.ShapeCert.Income.GP016P069S03
import Discharge.ShapeCert.Income.GP016P069S04
import Discharge.ShapeCert.Income.GP016P069S05
import Discharge.ShapeCert.Income.GP016P069S06
import Discharge.ShapeCert.Income.GP016P069S07
import Discharge.ShapeCert.Income.GP016P069S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 16 69 :=
    GP016P069S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 16 69 :=
    GP016P069S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 69 :=
    (Slice.join 16219
        (Slice.join 16039
        (Slice.join 15955
        (Slice.join 15899
        GP016P069S00.range310_0
        (Slice.join 15927
        GP016P069S00.range310_1
        GP016P069S00.range310_2))
        (Slice.join 15983
        GP016P069S00.range310_3
        (Slice.join 16011
        GP016P069S01.range310_4
        GP016P069S01.range310_5)))
        (Slice.join 16123
        (Slice.join 16067
        GP016P069S01.range310_6
        (Slice.join 16095
        GP016P069S01.range310_7
        GP016P069S01.range310_8))
        (Slice.join 16155
        GP016P069S02.range310_9
        (Slice.join 16187
        GP016P069S02.range310_10
        GP016P069S02.range310_11))))
        (Slice.join 16447
        (Slice.join 16323
        (Slice.join 16251
        GP016P069S02.range310_12
        (Slice.join 16287
        GP016P069S02.range310_13
        GP016P069S03.range310_14))
        (Slice.join 16363
        GP016P069S03.range310_15
        (Slice.join 16403
        GP016P069S03.range310_16
        GP016P069S03.range310_17)))
        (Slice.join 16603
        (Slice.join 16495
        GP016P069S03.range310_18
        (Slice.join 16547
        GP016P069S04.range310_19
        GP016P069S04.range310_20))
        (Slice.join 16743
        (Slice.join 16667
        GP016P069S04.range310_21
        GP016P069S04.range310_22)
        (Slice.join 16843
        GP016P069S04.range310_23
        GP016P069S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 69 :=
    (Slice.join 16203
        (Slice.join 16015
        (Slice.join 15943
        (Slice.join 15907
        GP016P069S05.range410_0
        GP016P069S05.range410_1)
        (Slice.join 15979
        GP016P069S05.range410_2
        GP016P069S05.range410_3))
        (Slice.join 16087
        (Slice.join 16051
        GP016P069S05.range410_4
        GP016P069S06.range410_5)
        (Slice.join 16123
        GP016P069S06.range410_6
        (Slice.join 16163
        GP016P069S06.range410_7
        GP016P069S06.range410_8))))
        (Slice.join 16403
        (Slice.join 16295
        (Slice.join 16247
        GP016P069S06.range410_9
        GP016P069S07.range410_10)
        (Slice.join 16347
        GP016P069S07.range410_11
        GP016P069S07.range410_12))
        (Slice.join 16543
        (Slice.join 16467
        GP016P069S07.range410_13
        GP016P069S07.range410_14)
        (Slice.join 16643
        GP016P069S07.range410_15
        (Slice.join 16847
        GP016P069S08.range410_16
        GP016P069S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P069Done
