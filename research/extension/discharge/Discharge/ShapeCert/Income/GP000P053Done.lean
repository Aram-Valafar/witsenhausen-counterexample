import Discharge.ShapeCert.Income.GP000P053S00
import Discharge.ShapeCert.Income.GP000P053S01
import Discharge.ShapeCert.Income.GP000P053S02
import Discharge.ShapeCert.Income.GP000P053S03
import Discharge.ShapeCert.Income.GP000P053S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP000P053Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 0 53 :=
    GP000P053S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 0 53 :=
    (Slice.join 27
        (Slice.join (-205)
        (Slice.join (-365)
        (Slice.join (-433)
        GP000P053S00.range110_0
        GP000P053S00.range110_1)
        (Slice.join (-305)
        GP000P053S00.range110_2
        (Slice.join (-253)
        GP000P053S00.range110_3
        GP000P053S00.range110_4)))
        (Slice.join (-81)
        (Slice.join (-161)
        GP000P053S01.range110_5
        (Slice.join (-121)
        GP000P053S01.range110_6
        GP000P053S01.range110_7))
        (Slice.join (-45)
        GP000P053S01.range110_8
        (Slice.join (-9)
        GP000P053S01.range110_9
        GP000P053S02.range110_10))))
        (Slice.join 247
        (Slice.join 135
        (Slice.join 63
        GP000P053S02.range110_11
        (Slice.join 99
        GP000P053S02.range110_12
        GP000P053S02.range110_13))
        (Slice.join 171
        GP000P053S02.range110_14
        (Slice.join 207
        GP000P053S03.range110_15
        GP000P053S03.range110_16)))
        (Slice.join 383
        (Slice.join 291
        GP000P053S03.range110_17
        (Slice.join 335
        GP000P053S03.range110_18
        GP000P053S03.range110_19))
        (Slice.join 435
        GP000P053S04.range110_20
        (Slice.join 495
        GP000P053S04.range110_21
        GP000P053S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP000P053Done
