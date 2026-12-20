import Discharge.ShapeCert.Income.GP020P074S00
import Discharge.ShapeCert.Income.GP020P074S01
import Discharge.ShapeCert.Income.GP020P074S02
import Discharge.ShapeCert.Income.GP020P074S03
import Discharge.ShapeCert.Income.GP020P074S04
import Discharge.ShapeCert.Income.GP020P074S05
import Discharge.ShapeCert.Income.GP020P074S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P074Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 20 74 :=
    GP020P074S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 20 74 :=
    GP020P074S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 74 :=
    (Slice.join 20667
        (Slice.join 20443
        (Slice.join 20247
        (Slice.join 20147
        GP020P074S00.range310_0
        GP020P074S00.range310_1)
        (Slice.join 20323
        GP020P074S00.range310_2
        (Slice.join 20387
        GP020P074S00.range310_3
        GP020P074S00.range310_4)))
        (Slice.join 20543
        (Slice.join 20495
        GP020P074S01.range310_5
        GP020P074S01.range310_6)
        (Slice.join 20587
        GP020P074S01.range310_7
        (Slice.join 20627
        GP020P074S01.range310_8
        GP020P074S01.range310_9))))
        (Slice.join 20835
        (Slice.join 20739
        (Slice.join 20703
        GP020P074S02.range310_10
        GP020P074S02.range310_11)
        (Slice.join 20771
        GP020P074S02.range310_12
        (Slice.join 20803
        GP020P074S02.range310_13
        GP020P074S02.range310_14)))
        (Slice.join 20923
        (Slice.join 20867
        GP020P074S03.range310_15
        (Slice.join 20895
        GP020P074S03.range310_16
        GP020P074S03.range310_17))
        (Slice.join 20951
        GP020P074S03.range310_18
        (Slice.join 20979
        GP020P074S03.range310_19
        GP020P074S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 20 74 :=
    (Slice.join 20751
        (Slice.join 20579
        (Slice.join 20399
        GP020P074S04.range410_0
        (Slice.join 20499
        GP020P074S04.range410_1
        GP020P074S04.range410_2))
        (Slice.join 20643
        GP020P074S04.range410_3
        (Slice.join 20699
        GP020P074S04.range410_4
        GP020P074S05.range410_5)))
        (Slice.join 20883
        (Slice.join 20799
        GP020P074S05.range410_6
        (Slice.join 20843
        GP020P074S05.range410_7
        GP020P074S05.range410_8))
        (Slice.join 20923
        GP020P074S05.range410_9
        (Slice.join 20959
        GP020P074S06.range410_10
        GP020P074S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P074Done
