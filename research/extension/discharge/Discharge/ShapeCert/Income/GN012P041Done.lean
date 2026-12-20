import Discharge.ShapeCert.Income.GN012P041S00
import Discharge.ShapeCert.Income.GN012P041S01
import Discharge.ShapeCert.Income.GN012P041S02
import Discharge.ShapeCert.Income.GN012P041S03
import Discharge.ShapeCert.Income.GN012P041S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN012P041Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-12) 41 :=
    GN012P041S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-12) 41 :=
    (Slice.join (-12261)
        (Slice.join (-12493)
        (Slice.join (-12653)
        (Slice.join (-12721)
        GN012P041S00.range110_0
        GN012P041S00.range110_1)
        (Slice.join (-12593)
        GN012P041S00.range110_2
        (Slice.join (-12541)
        GN012P041S00.range110_3
        GN012P041S00.range110_4)))
        (Slice.join (-12369)
        (Slice.join (-12449)
        GN012P041S01.range110_5
        (Slice.join (-12409)
        GN012P041S01.range110_6
        GN012P041S01.range110_7))
        (Slice.join (-12333)
        GN012P041S01.range110_8
        (Slice.join (-12297)
        GN012P041S01.range110_9
        GN012P041S02.range110_10))))
        (Slice.join (-12041)
        (Slice.join (-12153)
        (Slice.join (-12225)
        GN012P041S02.range110_11
        (Slice.join (-12189)
        GN012P041S02.range110_12
        GN012P041S02.range110_13))
        (Slice.join (-12117)
        GN012P041S02.range110_14
        (Slice.join (-12081)
        GN012P041S03.range110_15
        GN012P041S03.range110_16)))
        (Slice.join (-11905)
        (Slice.join (-11997)
        GN012P041S03.range110_17
        (Slice.join (-11953)
        GN012P041S03.range110_18
        GN012P041S03.range110_19))
        (Slice.join (-11853)
        GN012P041S04.range110_20
        (Slice.join (-11793)
        GN012P041S04.range110_21
        GN012P041S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN012P041Done
