import Discharge.ShapeCert.Income.GP003P056S00
import Discharge.ShapeCert.Income.GP003P056S01
import Discharge.ShapeCert.Income.GP003P056S02
import Discharge.ShapeCert.Income.GP003P056S03
import Discharge.ShapeCert.Income.GP003P056S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP003P056Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 3 56 :=
    GP003P056S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 3 56 :=
    (Slice.join 3099
        (Slice.join 2867
        (Slice.join 2707
        (Slice.join 2639
        GP003P056S00.range110_0
        GP003P056S00.range110_1)
        (Slice.join 2767
        GP003P056S00.range110_2
        (Slice.join 2819
        GP003P056S00.range110_3
        GP003P056S00.range110_4)))
        (Slice.join 2991
        (Slice.join 2911
        GP003P056S01.range110_5
        (Slice.join 2951
        GP003P056S01.range110_6
        GP003P056S01.range110_7))
        (Slice.join 3027
        GP003P056S01.range110_8
        (Slice.join 3063
        GP003P056S01.range110_9
        GP003P056S02.range110_10))))
        (Slice.join 3319
        (Slice.join 3207
        (Slice.join 3135
        GP003P056S02.range110_11
        (Slice.join 3171
        GP003P056S02.range110_12
        GP003P056S02.range110_13))
        (Slice.join 3243
        GP003P056S02.range110_14
        (Slice.join 3279
        GP003P056S03.range110_15
        GP003P056S03.range110_16)))
        (Slice.join 3455
        (Slice.join 3363
        GP003P056S03.range110_17
        (Slice.join 3407
        GP003P056S03.range110_18
        GP003P056S03.range110_19))
        (Slice.join 3507
        GP003P056S04.range110_20
        (Slice.join 3567
        GP003P056S04.range110_21
        GP003P056S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 3 56 :=
    GP003P056S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP003P056Done
