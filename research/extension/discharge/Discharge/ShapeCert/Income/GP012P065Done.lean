import Discharge.ShapeCert.Income.GP012P065S00
import Discharge.ShapeCert.Income.GP012P065S01
import Discharge.ShapeCert.Income.GP012P065S02
import Discharge.ShapeCert.Income.GP012P065S03
import Discharge.ShapeCert.Income.GP012P065S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP012P065Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 12 65 :=
    GP012P065S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 12 65 :=
    (Slice.join 12315
        (Slice.join 12083
        (Slice.join 11923
        (Slice.join 11855
        GP012P065S00.range110_0
        GP012P065S00.range110_1)
        (Slice.join 11983
        GP012P065S00.range110_2
        (Slice.join 12035
        GP012P065S00.range110_3
        GP012P065S00.range110_4)))
        (Slice.join 12207
        (Slice.join 12127
        GP012P065S01.range110_5
        (Slice.join 12167
        GP012P065S01.range110_6
        GP012P065S01.range110_7))
        (Slice.join 12243
        GP012P065S01.range110_8
        (Slice.join 12279
        GP012P065S01.range110_9
        GP012P065S02.range110_10))))
        (Slice.join 12535
        (Slice.join 12423
        (Slice.join 12351
        GP012P065S02.range110_11
        (Slice.join 12387
        GP012P065S02.range110_12
        GP012P065S02.range110_13))
        (Slice.join 12459
        GP012P065S02.range110_14
        (Slice.join 12495
        GP012P065S03.range110_15
        GP012P065S03.range110_16)))
        (Slice.join 12671
        (Slice.join 12579
        GP012P065S03.range110_17
        (Slice.join 12623
        GP012P065S03.range110_18
        GP012P065S03.range110_19))
        (Slice.join 12723
        GP012P065S04.range110_20
        (Slice.join 12783
        GP012P065S04.range110_21
        GP012P065S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 12 65 :=
    GP012P065S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP012P065Done
