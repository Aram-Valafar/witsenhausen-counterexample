import Discharge.ShapeCert.Income.GN001P052S00
import Discharge.ShapeCert.Income.GN001P052S01
import Discharge.ShapeCert.Income.GN001P052S02
import Discharge.ShapeCert.Income.GN001P052S03
import Discharge.ShapeCert.Income.GN001P052S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN001P052Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-1) 52 :=
    GN001P052S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-1) 52 :=
    (Slice.join (-997)
        (Slice.join (-1229)
        (Slice.join (-1389)
        (Slice.join (-1457)
        GN001P052S00.range110_0
        GN001P052S00.range110_1)
        (Slice.join (-1329)
        GN001P052S00.range110_2
        (Slice.join (-1277)
        GN001P052S00.range110_3
        GN001P052S00.range110_4)))
        (Slice.join (-1105)
        (Slice.join (-1185)
        GN001P052S01.range110_5
        (Slice.join (-1145)
        GN001P052S01.range110_6
        GN001P052S01.range110_7))
        (Slice.join (-1069)
        GN001P052S01.range110_8
        (Slice.join (-1033)
        GN001P052S01.range110_9
        GN001P052S02.range110_10))))
        (Slice.join (-777)
        (Slice.join (-889)
        (Slice.join (-961)
        GN001P052S02.range110_11
        (Slice.join (-925)
        GN001P052S02.range110_12
        GN001P052S02.range110_13))
        (Slice.join (-853)
        GN001P052S02.range110_14
        (Slice.join (-817)
        GN001P052S03.range110_15
        GN001P052S03.range110_16)))
        (Slice.join (-641)
        (Slice.join (-733)
        GN001P052S03.range110_17
        (Slice.join (-689)
        GN001P052S03.range110_18
        GN001P052S03.range110_19))
        (Slice.join (-589)
        GN001P052S04.range110_20
        (Slice.join (-529)
        GN001P052S04.range110_21
        GN001P052S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN001P052Done
