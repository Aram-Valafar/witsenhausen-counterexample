import Discharge.ShapeCert.Income.GP006P059S00
import Discharge.ShapeCert.Income.GP006P059S01
import Discharge.ShapeCert.Income.GP006P059S02
import Discharge.ShapeCert.Income.GP006P059S03
import Discharge.ShapeCert.Income.GP006P059S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP006P059Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 6 59 :=
    GP006P059S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 6 59 :=
    (Slice.join 6171
        (Slice.join 5939
        (Slice.join 5779
        (Slice.join 5711
        GP006P059S00.range110_0
        GP006P059S00.range110_1)
        (Slice.join 5839
        GP006P059S00.range110_2
        (Slice.join 5891
        GP006P059S00.range110_3
        GP006P059S00.range110_4)))
        (Slice.join 6063
        (Slice.join 5983
        GP006P059S01.range110_5
        (Slice.join 6023
        GP006P059S01.range110_6
        GP006P059S01.range110_7))
        (Slice.join 6099
        GP006P059S01.range110_8
        (Slice.join 6135
        GP006P059S01.range110_9
        GP006P059S02.range110_10))))
        (Slice.join 6391
        (Slice.join 6279
        (Slice.join 6207
        GP006P059S02.range110_11
        (Slice.join 6243
        GP006P059S02.range110_12
        GP006P059S02.range110_13))
        (Slice.join 6315
        GP006P059S02.range110_14
        (Slice.join 6351
        GP006P059S03.range110_15
        GP006P059S03.range110_16)))
        (Slice.join 6527
        (Slice.join 6435
        GP006P059S03.range110_17
        (Slice.join 6479
        GP006P059S03.range110_18
        GP006P059S03.range110_19))
        (Slice.join 6579
        GP006P059S04.range110_20
        (Slice.join 6639
        GP006P059S04.range110_21
        GP006P059S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 6 59 :=
    GP006P059S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP006P059Done
