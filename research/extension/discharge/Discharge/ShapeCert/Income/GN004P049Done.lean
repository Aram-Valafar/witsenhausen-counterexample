import Discharge.ShapeCert.Income.GN004P049S00
import Discharge.ShapeCert.Income.GN004P049S01
import Discharge.ShapeCert.Income.GN004P049S02
import Discharge.ShapeCert.Income.GN004P049S03
import Discharge.ShapeCert.Income.GN004P049S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN004P049Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-4) 49 :=
    GN004P049S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-4) 49 :=
    (Slice.join (-4069)
        (Slice.join (-4301)
        (Slice.join (-4461)
        (Slice.join (-4529)
        GN004P049S00.range110_0
        GN004P049S00.range110_1)
        (Slice.join (-4401)
        GN004P049S00.range110_2
        (Slice.join (-4349)
        GN004P049S00.range110_3
        GN004P049S00.range110_4)))
        (Slice.join (-4177)
        (Slice.join (-4257)
        GN004P049S01.range110_5
        (Slice.join (-4217)
        GN004P049S01.range110_6
        GN004P049S01.range110_7))
        (Slice.join (-4141)
        GN004P049S01.range110_8
        (Slice.join (-4105)
        GN004P049S01.range110_9
        GN004P049S02.range110_10))))
        (Slice.join (-3849)
        (Slice.join (-3961)
        (Slice.join (-4033)
        GN004P049S02.range110_11
        (Slice.join (-3997)
        GN004P049S02.range110_12
        GN004P049S02.range110_13))
        (Slice.join (-3925)
        GN004P049S02.range110_14
        (Slice.join (-3889)
        GN004P049S03.range110_15
        GN004P049S03.range110_16)))
        (Slice.join (-3713)
        (Slice.join (-3805)
        GN004P049S03.range110_17
        (Slice.join (-3761)
        GN004P049S03.range110_18
        GN004P049S03.range110_19))
        (Slice.join (-3661)
        GN004P049S04.range110_20
        (Slice.join (-3601)
        GN004P049S04.range110_21
        GN004P049S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN004P049Done
