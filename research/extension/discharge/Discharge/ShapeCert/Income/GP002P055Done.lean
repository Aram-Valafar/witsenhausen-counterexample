import Discharge.ShapeCert.Income.GP002P055S00
import Discharge.ShapeCert.Income.GP002P055S01
import Discharge.ShapeCert.Income.GP002P055S02
import Discharge.ShapeCert.Income.GP002P055S03
import Discharge.ShapeCert.Income.GP002P055S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP002P055Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 2 55 :=
    GP002P055S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 2 55 :=
    (Slice.join 2075
        (Slice.join 1843
        (Slice.join 1683
        (Slice.join 1615
        GP002P055S00.range110_0
        GP002P055S00.range110_1)
        (Slice.join 1743
        GP002P055S00.range110_2
        (Slice.join 1795
        GP002P055S00.range110_3
        GP002P055S00.range110_4)))
        (Slice.join 1967
        (Slice.join 1887
        GP002P055S01.range110_5
        (Slice.join 1927
        GP002P055S01.range110_6
        GP002P055S01.range110_7))
        (Slice.join 2003
        GP002P055S01.range110_8
        (Slice.join 2039
        GP002P055S01.range110_9
        GP002P055S02.range110_10))))
        (Slice.join 2295
        (Slice.join 2183
        (Slice.join 2111
        GP002P055S02.range110_11
        (Slice.join 2147
        GP002P055S02.range110_12
        GP002P055S02.range110_13))
        (Slice.join 2219
        GP002P055S02.range110_14
        (Slice.join 2255
        GP002P055S03.range110_15
        GP002P055S03.range110_16)))
        (Slice.join 2431
        (Slice.join 2339
        GP002P055S03.range110_17
        (Slice.join 2383
        GP002P055S03.range110_18
        GP002P055S03.range110_19))
        (Slice.join 2483
        GP002P055S04.range110_20
        (Slice.join 2543
        GP002P055S04.range110_21
        GP002P055S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP002P055Done
