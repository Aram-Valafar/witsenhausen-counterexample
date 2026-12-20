import Discharge.ShapeCert.Income.GP009P062S00
import Discharge.ShapeCert.Income.GP009P062S01
import Discharge.ShapeCert.Income.GP009P062S02
import Discharge.ShapeCert.Income.GP009P062S03
import Discharge.ShapeCert.Income.GP009P062S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP009P062Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 9 62 :=
    GP009P062S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 9 62 :=
    (Slice.join 9243
        (Slice.join 9011
        (Slice.join 8851
        (Slice.join 8783
        GP009P062S00.range110_0
        GP009P062S00.range110_1)
        (Slice.join 8911
        GP009P062S00.range110_2
        (Slice.join 8963
        GP009P062S00.range110_3
        GP009P062S00.range110_4)))
        (Slice.join 9135
        (Slice.join 9055
        GP009P062S01.range110_5
        (Slice.join 9095
        GP009P062S01.range110_6
        GP009P062S01.range110_7))
        (Slice.join 9171
        GP009P062S01.range110_8
        (Slice.join 9207
        GP009P062S01.range110_9
        GP009P062S02.range110_10))))
        (Slice.join 9463
        (Slice.join 9351
        (Slice.join 9279
        GP009P062S02.range110_11
        (Slice.join 9315
        GP009P062S02.range110_12
        GP009P062S02.range110_13))
        (Slice.join 9387
        GP009P062S02.range110_14
        (Slice.join 9423
        GP009P062S03.range110_15
        GP009P062S03.range110_16)))
        (Slice.join 9599
        (Slice.join 9507
        GP009P062S03.range110_17
        (Slice.join 9551
        GP009P062S03.range110_18
        GP009P062S03.range110_19))
        (Slice.join 9651
        GP009P062S04.range110_20
        (Slice.join 9711
        GP009P062S04.range110_21
        GP009P062S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 9 62 :=
    GP009P062S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP009P062Done
