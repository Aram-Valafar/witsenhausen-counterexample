import Discharge.ShapeCert.Income.GN003P050S00
import Discharge.ShapeCert.Income.GN003P050S01
import Discharge.ShapeCert.Income.GN003P050S02
import Discharge.ShapeCert.Income.GN003P050S03
import Discharge.ShapeCert.Income.GN003P050S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN003P050Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-3) 50 :=
    GN003P050S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-3) 50 :=
    (Slice.join (-3045)
        (Slice.join (-3277)
        (Slice.join (-3437)
        (Slice.join (-3505)
        GN003P050S00.range110_0
        GN003P050S00.range110_1)
        (Slice.join (-3377)
        GN003P050S00.range110_2
        (Slice.join (-3325)
        GN003P050S00.range110_3
        GN003P050S00.range110_4)))
        (Slice.join (-3153)
        (Slice.join (-3233)
        GN003P050S01.range110_5
        (Slice.join (-3193)
        GN003P050S01.range110_6
        GN003P050S01.range110_7))
        (Slice.join (-3117)
        GN003P050S01.range110_8
        (Slice.join (-3081)
        GN003P050S01.range110_9
        GN003P050S02.range110_10))))
        (Slice.join (-2825)
        (Slice.join (-2937)
        (Slice.join (-3009)
        GN003P050S02.range110_11
        (Slice.join (-2973)
        GN003P050S02.range110_12
        GN003P050S02.range110_13))
        (Slice.join (-2901)
        GN003P050S02.range110_14
        (Slice.join (-2865)
        GN003P050S03.range110_15
        GN003P050S03.range110_16)))
        (Slice.join (-2689)
        (Slice.join (-2781)
        GN003P050S03.range110_17
        (Slice.join (-2737)
        GN003P050S03.range110_18
        GN003P050S03.range110_19))
        (Slice.join (-2637)
        GN003P050S04.range110_20
        (Slice.join (-2577)
        GN003P050S04.range110_21
        GN003P050S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN003P050Done
