import Discharge.ShapeCert.Income.GP010P063S00
import Discharge.ShapeCert.Income.GP010P063S01
import Discharge.ShapeCert.Income.GP010P063S02
import Discharge.ShapeCert.Income.GP010P063S03
import Discharge.ShapeCert.Income.GP010P063S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP010P063Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 10 63 :=
    GP010P063S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 10 63 :=
    (Slice.join 10267
        (Slice.join 10035
        (Slice.join 9875
        (Slice.join 9807
        GP010P063S00.range110_0
        GP010P063S00.range110_1)
        (Slice.join 9935
        GP010P063S00.range110_2
        (Slice.join 9987
        GP010P063S00.range110_3
        GP010P063S00.range110_4)))
        (Slice.join 10159
        (Slice.join 10079
        GP010P063S01.range110_5
        (Slice.join 10119
        GP010P063S01.range110_6
        GP010P063S01.range110_7))
        (Slice.join 10195
        GP010P063S01.range110_8
        (Slice.join 10231
        GP010P063S01.range110_9
        GP010P063S02.range110_10))))
        (Slice.join 10487
        (Slice.join 10375
        (Slice.join 10303
        GP010P063S02.range110_11
        (Slice.join 10339
        GP010P063S02.range110_12
        GP010P063S02.range110_13))
        (Slice.join 10411
        GP010P063S02.range110_14
        (Slice.join 10447
        GP010P063S03.range110_15
        GP010P063S03.range110_16)))
        (Slice.join 10623
        (Slice.join 10531
        GP010P063S03.range110_17
        (Slice.join 10575
        GP010P063S03.range110_18
        GP010P063S03.range110_19))
        (Slice.join 10675
        GP010P063S04.range110_20
        (Slice.join 10735
        GP010P063S04.range110_21
        GP010P063S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 10 63 :=
    GP010P063S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP010P063Done
