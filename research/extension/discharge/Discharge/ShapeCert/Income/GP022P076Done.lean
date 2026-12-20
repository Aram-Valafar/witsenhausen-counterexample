import Discharge.ShapeCert.Income.GP022P076S00
import Discharge.ShapeCert.Income.GP022P076S01
import Discharge.ShapeCert.Income.GP022P076S02
import Discharge.ShapeCert.Income.GP022P076S03
import Discharge.ShapeCert.Income.GP022P076S04
import Discharge.ShapeCert.Income.GP022P076S05
import Discharge.ShapeCert.Income.GP022P076S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P076Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 22 76 :=
    GP022P076S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 22 76 :=
    (Slice.join 22715
        (Slice.join 22491
        (Slice.join 22295
        (Slice.join 22195
        GP022P076S00.range310_0
        GP022P076S00.range310_1)
        (Slice.join 22371
        GP022P076S00.range310_2
        (Slice.join 22435
        GP022P076S00.range310_3
        GP022P076S00.range310_4)))
        (Slice.join 22591
        (Slice.join 22543
        GP022P076S01.range310_5
        GP022P076S01.range310_6)
        (Slice.join 22635
        GP022P076S01.range310_7
        (Slice.join 22675
        GP022P076S01.range310_8
        GP022P076S01.range310_9))))
        (Slice.join 22883
        (Slice.join 22787
        (Slice.join 22751
        GP022P076S02.range310_10
        GP022P076S02.range310_11)
        (Slice.join 22819
        GP022P076S02.range310_12
        (Slice.join 22851
        GP022P076S02.range310_13
        GP022P076S02.range310_14)))
        (Slice.join 22971
        (Slice.join 22915
        GP022P076S03.range310_15
        (Slice.join 22943
        GP022P076S03.range310_16
        GP022P076S03.range310_17))
        (Slice.join 22999
        GP022P076S03.range310_18
        (Slice.join 23027
        GP022P076S03.range310_19
        GP022P076S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 22 76 :=
    (Slice.join 22799
        (Slice.join 22627
        (Slice.join 22447
        GP022P076S04.range410_0
        (Slice.join 22547
        GP022P076S04.range410_1
        GP022P076S04.range410_2))
        (Slice.join 22691
        GP022P076S04.range410_3
        (Slice.join 22747
        GP022P076S04.range410_4
        GP022P076S05.range410_5)))
        (Slice.join 22931
        (Slice.join 22847
        GP022P076S05.range410_6
        (Slice.join 22891
        GP022P076S05.range410_7
        GP022P076S05.range410_8))
        (Slice.join 22971
        GP022P076S05.range410_9
        (Slice.join 23007
        GP022P076S06.range410_10
        GP022P076S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP022P076Done
