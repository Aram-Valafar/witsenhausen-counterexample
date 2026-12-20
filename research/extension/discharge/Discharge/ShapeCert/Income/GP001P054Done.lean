import Discharge.ShapeCert.Income.GP001P054S00
import Discharge.ShapeCert.Income.GP001P054S01
import Discharge.ShapeCert.Income.GP001P054S02
import Discharge.ShapeCert.Income.GP001P054S03
import Discharge.ShapeCert.Income.GP001P054S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP001P054Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 1 54 :=
    GP001P054S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 1 54 :=
    (Slice.join 1051
        (Slice.join 819
        (Slice.join 659
        (Slice.join 591
        GP001P054S00.range110_0
        GP001P054S00.range110_1)
        (Slice.join 719
        GP001P054S00.range110_2
        (Slice.join 771
        GP001P054S00.range110_3
        GP001P054S00.range110_4)))
        (Slice.join 943
        (Slice.join 863
        GP001P054S01.range110_5
        (Slice.join 903
        GP001P054S01.range110_6
        GP001P054S01.range110_7))
        (Slice.join 979
        GP001P054S01.range110_8
        (Slice.join 1015
        GP001P054S01.range110_9
        GP001P054S02.range110_10))))
        (Slice.join 1271
        (Slice.join 1159
        (Slice.join 1087
        GP001P054S02.range110_11
        (Slice.join 1123
        GP001P054S02.range110_12
        GP001P054S02.range110_13))
        (Slice.join 1195
        GP001P054S02.range110_14
        (Slice.join 1231
        GP001P054S03.range110_15
        GP001P054S03.range110_16)))
        (Slice.join 1407
        (Slice.join 1315
        GP001P054S03.range110_17
        (Slice.join 1359
        GP001P054S03.range110_18
        GP001P054S03.range110_19))
        (Slice.join 1459
        GP001P054S04.range110_20
        (Slice.join 1519
        GP001P054S04.range110_21
        GP001P054S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP001P054Done
