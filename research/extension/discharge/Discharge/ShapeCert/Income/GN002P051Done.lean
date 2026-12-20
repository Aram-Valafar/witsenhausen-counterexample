import Discharge.ShapeCert.Income.GN002P051S00
import Discharge.ShapeCert.Income.GN002P051S01
import Discharge.ShapeCert.Income.GN002P051S02
import Discharge.ShapeCert.Income.GN002P051S03
import Discharge.ShapeCert.Income.GN002P051S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN002P051Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-2) 51 :=
    GN002P051S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-2) 51 :=
    (Slice.join (-2021)
        (Slice.join (-2253)
        (Slice.join (-2413)
        (Slice.join (-2481)
        GN002P051S00.range110_0
        GN002P051S00.range110_1)
        (Slice.join (-2353)
        GN002P051S00.range110_2
        (Slice.join (-2301)
        GN002P051S00.range110_3
        GN002P051S00.range110_4)))
        (Slice.join (-2129)
        (Slice.join (-2209)
        GN002P051S01.range110_5
        (Slice.join (-2169)
        GN002P051S01.range110_6
        GN002P051S01.range110_7))
        (Slice.join (-2093)
        GN002P051S01.range110_8
        (Slice.join (-2057)
        GN002P051S01.range110_9
        GN002P051S02.range110_10))))
        (Slice.join (-1801)
        (Slice.join (-1913)
        (Slice.join (-1985)
        GN002P051S02.range110_11
        (Slice.join (-1949)
        GN002P051S02.range110_12
        GN002P051S02.range110_13))
        (Slice.join (-1877)
        GN002P051S02.range110_14
        (Slice.join (-1841)
        GN002P051S03.range110_15
        GN002P051S03.range110_16)))
        (Slice.join (-1665)
        (Slice.join (-1757)
        GN002P051S03.range110_17
        (Slice.join (-1713)
        GN002P051S03.range110_18
        GN002P051S03.range110_19))
        (Slice.join (-1613)
        GN002P051S04.range110_20
        (Slice.join (-1553)
        GN002P051S04.range110_21
        GN002P051S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN002P051Done
