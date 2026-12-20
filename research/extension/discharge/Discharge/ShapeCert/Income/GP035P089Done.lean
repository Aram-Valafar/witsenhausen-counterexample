import Discharge.ShapeCert.Income.GP035P089S00
import Discharge.ShapeCert.Income.GP035P089S01
import Discharge.ShapeCert.Income.GP035P089S02
import Discharge.ShapeCert.Income.GP035P089S03
import Discharge.ShapeCert.Income.GP035P089S04
import Discharge.ShapeCert.Income.GP035P089S05
import Discharge.ShapeCert.Income.GP035P089S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P089Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 35 89 :=
    GP035P089S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 35 89 :=
    (Slice.join 36027
        (Slice.join 35803
        (Slice.join 35607
        (Slice.join 35507
        GP035P089S00.range310_0
        GP035P089S00.range310_1)
        (Slice.join 35683
        GP035P089S00.range310_2
        (Slice.join 35747
        GP035P089S00.range310_3
        GP035P089S00.range310_4)))
        (Slice.join 35903
        (Slice.join 35855
        GP035P089S01.range310_5
        GP035P089S01.range310_6)
        (Slice.join 35947
        GP035P089S01.range310_7
        (Slice.join 35987
        GP035P089S01.range310_8
        GP035P089S01.range310_9))))
        (Slice.join 36195
        (Slice.join 36099
        (Slice.join 36063
        GP035P089S02.range310_10
        GP035P089S02.range310_11)
        (Slice.join 36131
        GP035P089S02.range310_12
        (Slice.join 36163
        GP035P089S02.range310_13
        GP035P089S02.range310_14)))
        (Slice.join 36283
        (Slice.join 36227
        GP035P089S03.range310_15
        (Slice.join 36255
        GP035P089S03.range310_16
        GP035P089S03.range310_17))
        (Slice.join 36311
        GP035P089S03.range310_18
        (Slice.join 36339
        GP035P089S03.range310_19
        GP035P089S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 35 89 :=
    (Slice.join 36111
        (Slice.join 35939
        (Slice.join 35759
        GP035P089S04.range410_0
        (Slice.join 35859
        GP035P089S04.range410_1
        GP035P089S04.range410_2))
        (Slice.join 36003
        GP035P089S04.range410_3
        (Slice.join 36059
        GP035P089S04.range410_4
        GP035P089S05.range410_5)))
        (Slice.join 36243
        (Slice.join 36159
        GP035P089S05.range410_6
        (Slice.join 36203
        GP035P089S05.range410_7
        GP035P089S05.range410_8))
        (Slice.join 36283
        GP035P089S05.range410_9
        (Slice.join 36319
        GP035P089S06.range410_10
        GP035P089S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP035P089Done
