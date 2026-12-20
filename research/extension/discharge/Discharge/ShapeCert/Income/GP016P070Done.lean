import Discharge.ShapeCert.Income.GP016P070S00
import Discharge.ShapeCert.Income.GP016P070S01
import Discharge.ShapeCert.Income.GP016P070S02
import Discharge.ShapeCert.Income.GP016P070S03
import Discharge.ShapeCert.Income.GP016P070S04
import Discharge.ShapeCert.Income.GP016P070S05
import Discharge.ShapeCert.Income.GP016P070S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P070Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 16 70 :=
    GP016P070S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 16 70 :=
    GP016P070S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 16 70 :=
    (Slice.join 16571
        (Slice.join 16347
        (Slice.join 16151
        (Slice.join 16051
        GP016P070S00.range310_0
        GP016P070S00.range310_1)
        (Slice.join 16227
        GP016P070S00.range310_2
        (Slice.join 16291
        GP016P070S00.range310_3
        GP016P070S00.range310_4)))
        (Slice.join 16447
        (Slice.join 16399
        GP016P070S01.range310_5
        GP016P070S01.range310_6)
        (Slice.join 16491
        GP016P070S01.range310_7
        (Slice.join 16531
        GP016P070S01.range310_8
        GP016P070S01.range310_9))))
        (Slice.join 16739
        (Slice.join 16643
        (Slice.join 16607
        GP016P070S02.range310_10
        GP016P070S02.range310_11)
        (Slice.join 16675
        GP016P070S02.range310_12
        (Slice.join 16707
        GP016P070S02.range310_13
        GP016P070S02.range310_14)))
        (Slice.join 16827
        (Slice.join 16771
        GP016P070S03.range310_15
        (Slice.join 16799
        GP016P070S03.range310_16
        GP016P070S03.range310_17))
        (Slice.join 16855
        GP016P070S03.range310_18
        (Slice.join 16883
        GP016P070S03.range310_19
        GP016P070S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 16 70 :=
    (Slice.join 16655
        (Slice.join 16483
        (Slice.join 16303
        GP016P070S04.range410_0
        (Slice.join 16403
        GP016P070S04.range410_1
        GP016P070S04.range410_2))
        (Slice.join 16547
        GP016P070S04.range410_3
        (Slice.join 16603
        GP016P070S04.range410_4
        GP016P070S05.range410_5)))
        (Slice.join 16787
        (Slice.join 16703
        GP016P070S05.range410_6
        (Slice.join 16747
        GP016P070S05.range410_7
        GP016P070S05.range410_8))
        (Slice.join 16827
        GP016P070S05.range410_9
        (Slice.join 16863
        GP016P070S06.range410_10
        GP016P070S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP016P070Done
