import Discharge.ShapeCert.Income.GP036P089S00
import Discharge.ShapeCert.Income.GP036P089S01
import Discharge.ShapeCert.Income.GP036P089S02
import Discharge.ShapeCert.Income.GP036P089S03
import Discharge.ShapeCert.Income.GP036P089S04
import Discharge.ShapeCert.Income.GP036P089S05
import Discharge.ShapeCert.Income.GP036P089S06
import Discharge.ShapeCert.Income.GP036P089S07
import Discharge.ShapeCert.Income.GP036P089S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 36 89 :=
    GP036P089S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 89 :=
    (Slice.join 36699
        (Slice.join 36519
        (Slice.join 36435
        (Slice.join 36379
        GP036P089S00.range310_0
        (Slice.join 36407
        GP036P089S00.range310_1
        GP036P089S00.range310_2))
        (Slice.join 36463
        GP036P089S00.range310_3
        (Slice.join 36491
        GP036P089S00.range310_4
        GP036P089S01.range310_5)))
        (Slice.join 36603
        (Slice.join 36547
        GP036P089S01.range310_6
        (Slice.join 36575
        GP036P089S01.range310_7
        GP036P089S01.range310_8))
        (Slice.join 36635
        GP036P089S01.range310_9
        (Slice.join 36667
        GP036P089S02.range310_10
        GP036P089S02.range310_11))))
        (Slice.join 36927
        (Slice.join 36803
        (Slice.join 36731
        GP036P089S02.range310_12
        (Slice.join 36767
        GP036P089S02.range310_13
        GP036P089S02.range310_14))
        (Slice.join 36843
        GP036P089S03.range310_15
        (Slice.join 36883
        GP036P089S03.range310_16
        GP036P089S03.range310_17)))
        (Slice.join 37083
        (Slice.join 36975
        GP036P089S03.range310_18
        (Slice.join 37027
        GP036P089S03.range310_19
        GP036P089S04.range310_20))
        (Slice.join 37223
        (Slice.join 37147
        GP036P089S04.range310_21
        GP036P089S04.range310_22)
        (Slice.join 37323
        GP036P089S04.range310_23
        GP036P089S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 89 :=
    (Slice.join 36683
        (Slice.join 36495
        (Slice.join 36423
        (Slice.join 36387
        GP036P089S04.range410_0
        GP036P089S05.range410_1)
        (Slice.join 36459
        GP036P089S05.range410_2
        GP036P089S05.range410_3))
        (Slice.join 36567
        (Slice.join 36531
        GP036P089S05.range410_4
        GP036P089S05.range410_5)
        (Slice.join 36603
        GP036P089S06.range410_6
        (Slice.join 36643
        GP036P089S06.range410_7
        GP036P089S06.range410_8))))
        (Slice.join 36883
        (Slice.join 36775
        (Slice.join 36727
        GP036P089S06.range410_9
        GP036P089S06.range410_10)
        (Slice.join 36827
        GP036P089S07.range410_11
        GP036P089S07.range410_12))
        (Slice.join 37023
        (Slice.join 36947
        GP036P089S07.range410_13
        GP036P089S07.range410_14)
        (Slice.join 37123
        GP036P089S07.range410_15
        (Slice.join 37327
        GP036P089S07.range410_16
        GP036P089S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P089Done
