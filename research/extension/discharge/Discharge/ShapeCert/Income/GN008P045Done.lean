import Discharge.ShapeCert.Income.GN008P045S00
import Discharge.ShapeCert.Income.GN008P045S01
import Discharge.ShapeCert.Income.GN008P045S02
import Discharge.ShapeCert.Income.GN008P045S03
import Discharge.ShapeCert.Income.GN008P045S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN008P045Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-8) 45 :=
    GN008P045S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-8) 45 :=
    (Slice.join (-8165)
        (Slice.join (-8397)
        (Slice.join (-8557)
        (Slice.join (-8625)
        GN008P045S00.range110_0
        GN008P045S00.range110_1)
        (Slice.join (-8497)
        GN008P045S00.range110_2
        (Slice.join (-8445)
        GN008P045S00.range110_3
        GN008P045S00.range110_4)))
        (Slice.join (-8273)
        (Slice.join (-8353)
        GN008P045S01.range110_5
        (Slice.join (-8313)
        GN008P045S01.range110_6
        GN008P045S01.range110_7))
        (Slice.join (-8237)
        GN008P045S01.range110_8
        (Slice.join (-8201)
        GN008P045S01.range110_9
        GN008P045S02.range110_10))))
        (Slice.join (-7945)
        (Slice.join (-8057)
        (Slice.join (-8129)
        GN008P045S02.range110_11
        (Slice.join (-8093)
        GN008P045S02.range110_12
        GN008P045S02.range110_13))
        (Slice.join (-8021)
        GN008P045S02.range110_14
        (Slice.join (-7985)
        GN008P045S03.range110_15
        GN008P045S03.range110_16)))
        (Slice.join (-7809)
        (Slice.join (-7901)
        GN008P045S03.range110_17
        (Slice.join (-7857)
        GN008P045S03.range110_18
        GN008P045S03.range110_19))
        (Slice.join (-7757)
        GN008P045S04.range110_20
        (Slice.join (-7697)
        GN008P045S04.range110_21
        GN008P045S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN008P045Done
