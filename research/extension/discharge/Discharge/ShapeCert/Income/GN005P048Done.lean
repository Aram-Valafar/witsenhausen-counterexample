import Discharge.ShapeCert.Income.GN005P048S00
import Discharge.ShapeCert.Income.GN005P048S01
import Discharge.ShapeCert.Income.GN005P048S02
import Discharge.ShapeCert.Income.GN005P048S03
import Discharge.ShapeCert.Income.GN005P048S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN005P048Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-5) 48 :=
    GN005P048S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-5) 48 :=
    (Slice.join (-5093)
        (Slice.join (-5325)
        (Slice.join (-5485)
        (Slice.join (-5553)
        GN005P048S00.range110_0
        GN005P048S00.range110_1)
        (Slice.join (-5425)
        GN005P048S00.range110_2
        (Slice.join (-5373)
        GN005P048S00.range110_3
        GN005P048S00.range110_4)))
        (Slice.join (-5201)
        (Slice.join (-5281)
        GN005P048S01.range110_5
        (Slice.join (-5241)
        GN005P048S01.range110_6
        GN005P048S01.range110_7))
        (Slice.join (-5165)
        GN005P048S01.range110_8
        (Slice.join (-5129)
        GN005P048S01.range110_9
        GN005P048S02.range110_10))))
        (Slice.join (-4873)
        (Slice.join (-4985)
        (Slice.join (-5057)
        GN005P048S02.range110_11
        (Slice.join (-5021)
        GN005P048S02.range110_12
        GN005P048S02.range110_13))
        (Slice.join (-4949)
        GN005P048S02.range110_14
        (Slice.join (-4913)
        GN005P048S03.range110_15
        GN005P048S03.range110_16)))
        (Slice.join (-4737)
        (Slice.join (-4829)
        GN005P048S03.range110_17
        (Slice.join (-4785)
        GN005P048S03.range110_18
        GN005P048S03.range110_19))
        (Slice.join (-4685)
        GN005P048S04.range110_20
        (Slice.join (-4625)
        GN005P048S04.range110_21
        GN005P048S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN005P048Done
