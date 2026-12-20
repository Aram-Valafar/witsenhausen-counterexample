import Discharge.ShapeCert.Income.GP004P057S00
import Discharge.ShapeCert.Income.GP004P057S01
import Discharge.ShapeCert.Income.GP004P057S02
import Discharge.ShapeCert.Income.GP004P057S03
import Discharge.ShapeCert.Income.GP004P057S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP004P057Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 4 57 :=
    GP004P057S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 4 57 :=
    (Slice.join 4123
        (Slice.join 3891
        (Slice.join 3731
        (Slice.join 3663
        GP004P057S00.range110_0
        GP004P057S00.range110_1)
        (Slice.join 3791
        GP004P057S00.range110_2
        (Slice.join 3843
        GP004P057S00.range110_3
        GP004P057S00.range110_4)))
        (Slice.join 4015
        (Slice.join 3935
        GP004P057S01.range110_5
        (Slice.join 3975
        GP004P057S01.range110_6
        GP004P057S01.range110_7))
        (Slice.join 4051
        GP004P057S01.range110_8
        (Slice.join 4087
        GP004P057S01.range110_9
        GP004P057S02.range110_10))))
        (Slice.join 4343
        (Slice.join 4231
        (Slice.join 4159
        GP004P057S02.range110_11
        (Slice.join 4195
        GP004P057S02.range110_12
        GP004P057S02.range110_13))
        (Slice.join 4267
        GP004P057S02.range110_14
        (Slice.join 4303
        GP004P057S03.range110_15
        GP004P057S03.range110_16)))
        (Slice.join 4479
        (Slice.join 4387
        GP004P057S03.range110_17
        (Slice.join 4431
        GP004P057S03.range110_18
        GP004P057S03.range110_19))
        (Slice.join 4531
        GP004P057S04.range110_20
        (Slice.join 4591
        GP004P057S04.range110_21
        GP004P057S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 4 57 :=
    GP004P057S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP004P057Done
