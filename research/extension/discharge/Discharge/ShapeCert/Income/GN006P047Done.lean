import Discharge.ShapeCert.Income.GN006P047S00
import Discharge.ShapeCert.Income.GN006P047S01
import Discharge.ShapeCert.Income.GN006P047S02
import Discharge.ShapeCert.Income.GN006P047S03
import Discharge.ShapeCert.Income.GN006P047S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN006P047Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-6) 47 :=
    GN006P047S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-6) 47 :=
    (Slice.join (-6117)
        (Slice.join (-6349)
        (Slice.join (-6509)
        (Slice.join (-6577)
        GN006P047S00.range110_0
        GN006P047S00.range110_1)
        (Slice.join (-6449)
        GN006P047S00.range110_2
        (Slice.join (-6397)
        GN006P047S00.range110_3
        GN006P047S00.range110_4)))
        (Slice.join (-6225)
        (Slice.join (-6305)
        GN006P047S01.range110_5
        (Slice.join (-6265)
        GN006P047S01.range110_6
        GN006P047S01.range110_7))
        (Slice.join (-6189)
        GN006P047S01.range110_8
        (Slice.join (-6153)
        GN006P047S01.range110_9
        GN006P047S02.range110_10))))
        (Slice.join (-5897)
        (Slice.join (-6009)
        (Slice.join (-6081)
        GN006P047S02.range110_11
        (Slice.join (-6045)
        GN006P047S02.range110_12
        GN006P047S02.range110_13))
        (Slice.join (-5973)
        GN006P047S02.range110_14
        (Slice.join (-5937)
        GN006P047S03.range110_15
        GN006P047S03.range110_16)))
        (Slice.join (-5761)
        (Slice.join (-5853)
        GN006P047S03.range110_17
        (Slice.join (-5809)
        GN006P047S03.range110_18
        GN006P047S03.range110_19))
        (Slice.join (-5709)
        GN006P047S04.range110_20
        (Slice.join (-5649)
        GN006P047S04.range110_21
        GN006P047S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN006P047Done
