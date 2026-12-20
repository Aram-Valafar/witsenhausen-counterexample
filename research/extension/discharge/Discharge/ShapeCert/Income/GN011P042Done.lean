import Discharge.ShapeCert.Income.GN011P042S00
import Discharge.ShapeCert.Income.GN011P042S01
import Discharge.ShapeCert.Income.GN011P042S02
import Discharge.ShapeCert.Income.GN011P042S03
import Discharge.ShapeCert.Income.GN011P042S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN011P042Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-11) 42 :=
    GN011P042S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-11) 42 :=
    (Slice.join (-11237)
        (Slice.join (-11469)
        (Slice.join (-11629)
        (Slice.join (-11697)
        GN011P042S00.range110_0
        GN011P042S00.range110_1)
        (Slice.join (-11569)
        GN011P042S00.range110_2
        (Slice.join (-11517)
        GN011P042S00.range110_3
        GN011P042S00.range110_4)))
        (Slice.join (-11345)
        (Slice.join (-11425)
        GN011P042S01.range110_5
        (Slice.join (-11385)
        GN011P042S01.range110_6
        GN011P042S01.range110_7))
        (Slice.join (-11309)
        GN011P042S01.range110_8
        (Slice.join (-11273)
        GN011P042S01.range110_9
        GN011P042S02.range110_10))))
        (Slice.join (-11017)
        (Slice.join (-11129)
        (Slice.join (-11201)
        GN011P042S02.range110_11
        (Slice.join (-11165)
        GN011P042S02.range110_12
        GN011P042S02.range110_13))
        (Slice.join (-11093)
        GN011P042S02.range110_14
        (Slice.join (-11057)
        GN011P042S03.range110_15
        GN011P042S03.range110_16)))
        (Slice.join (-10881)
        (Slice.join (-10973)
        GN011P042S03.range110_17
        (Slice.join (-10929)
        GN011P042S03.range110_18
        GN011P042S03.range110_19))
        (Slice.join (-10829)
        GN011P042S04.range110_20
        (Slice.join (-10769)
        GN011P042S04.range110_21
        GN011P042S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN011P042Done
