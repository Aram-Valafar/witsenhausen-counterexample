import Discharge.ShapeCert.Income.GN009P044S00
import Discharge.ShapeCert.Income.GN009P044S01
import Discharge.ShapeCert.Income.GN009P044S02
import Discharge.ShapeCert.Income.GN009P044S03
import Discharge.ShapeCert.Income.GN009P044S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN009P044Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-9) 44 :=
    GN009P044S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-9) 44 :=
    (Slice.join (-9189)
        (Slice.join (-9421)
        (Slice.join (-9581)
        (Slice.join (-9649)
        GN009P044S00.range110_0
        GN009P044S00.range110_1)
        (Slice.join (-9521)
        GN009P044S00.range110_2
        (Slice.join (-9469)
        GN009P044S00.range110_3
        GN009P044S00.range110_4)))
        (Slice.join (-9297)
        (Slice.join (-9377)
        GN009P044S01.range110_5
        (Slice.join (-9337)
        GN009P044S01.range110_6
        GN009P044S01.range110_7))
        (Slice.join (-9261)
        GN009P044S01.range110_8
        (Slice.join (-9225)
        GN009P044S01.range110_9
        GN009P044S02.range110_10))))
        (Slice.join (-8969)
        (Slice.join (-9081)
        (Slice.join (-9153)
        GN009P044S02.range110_11
        (Slice.join (-9117)
        GN009P044S02.range110_12
        GN009P044S02.range110_13))
        (Slice.join (-9045)
        GN009P044S02.range110_14
        (Slice.join (-9009)
        GN009P044S03.range110_15
        GN009P044S03.range110_16)))
        (Slice.join (-8833)
        (Slice.join (-8925)
        GN009P044S03.range110_17
        (Slice.join (-8881)
        GN009P044S03.range110_18
        GN009P044S03.range110_19))
        (Slice.join (-8781)
        GN009P044S04.range110_20
        (Slice.join (-8721)
        GN009P044S04.range110_21
        GN009P044S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN009P044Done
