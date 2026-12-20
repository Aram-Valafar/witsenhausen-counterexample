import Discharge.ShapeCert.Income.GN007P046S00
import Discharge.ShapeCert.Income.GN007P046S01
import Discharge.ShapeCert.Income.GN007P046S02
import Discharge.ShapeCert.Income.GN007P046S03
import Discharge.ShapeCert.Income.GN007P046S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN007P046Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-7) 46 :=
    GN007P046S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-7) 46 :=
    (Slice.join (-7141)
        (Slice.join (-7373)
        (Slice.join (-7533)
        (Slice.join (-7601)
        GN007P046S00.range110_0
        GN007P046S00.range110_1)
        (Slice.join (-7473)
        GN007P046S00.range110_2
        (Slice.join (-7421)
        GN007P046S00.range110_3
        GN007P046S00.range110_4)))
        (Slice.join (-7249)
        (Slice.join (-7329)
        GN007P046S01.range110_5
        (Slice.join (-7289)
        GN007P046S01.range110_6
        GN007P046S01.range110_7))
        (Slice.join (-7213)
        GN007P046S01.range110_8
        (Slice.join (-7177)
        GN007P046S01.range110_9
        GN007P046S02.range110_10))))
        (Slice.join (-6921)
        (Slice.join (-7033)
        (Slice.join (-7105)
        GN007P046S02.range110_11
        (Slice.join (-7069)
        GN007P046S02.range110_12
        GN007P046S02.range110_13))
        (Slice.join (-6997)
        GN007P046S02.range110_14
        (Slice.join (-6961)
        GN007P046S03.range110_15
        GN007P046S03.range110_16)))
        (Slice.join (-6785)
        (Slice.join (-6877)
        GN007P046S03.range110_17
        (Slice.join (-6833)
        GN007P046S03.range110_18
        GN007P046S03.range110_19))
        (Slice.join (-6733)
        GN007P046S04.range110_20
        (Slice.join (-6673)
        GN007P046S04.range110_21
        GN007P046S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN007P046Done
