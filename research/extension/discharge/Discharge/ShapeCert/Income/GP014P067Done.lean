import Discharge.ShapeCert.Income.GP014P067S00
import Discharge.ShapeCert.Income.GP014P067S01
import Discharge.ShapeCert.Income.GP014P067S02
import Discharge.ShapeCert.Income.GP014P067S03
import Discharge.ShapeCert.Income.GP014P067S04
import Discharge.ShapeCert.Income.GP014P067S05
import Discharge.ShapeCert.Income.GP014P067S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 14 67 :=
    GP014P067S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 14 67 :=
    GP014P067S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 14 67 :=
    (Slice.join 14171
        (Slice.join 13991
        (Slice.join 13907
        (Slice.join 13851
        GP014P067S00.range310_0
        (Slice.join 13879
        GP014P067S00.range310_1
        GP014P067S00.range310_2))
        (Slice.join 13935
        GP014P067S00.range310_3
        (Slice.join 13963
        GP014P067S01.range310_4
        GP014P067S01.range310_5)))
        (Slice.join 14075
        (Slice.join 14019
        GP014P067S01.range310_6
        (Slice.join 14047
        GP014P067S01.range310_7
        GP014P067S01.range310_8))
        (Slice.join 14107
        GP014P067S02.range310_9
        (Slice.join 14139
        GP014P067S02.range310_10
        GP014P067S02.range310_11))))
        (Slice.join 14399
        (Slice.join 14275
        (Slice.join 14203
        GP014P067S02.range310_12
        (Slice.join 14239
        GP014P067S02.range310_13
        GP014P067S03.range310_14))
        (Slice.join 14315
        GP014P067S03.range310_15
        (Slice.join 14355
        GP014P067S03.range310_16
        GP014P067S03.range310_17)))
        (Slice.join 14555
        (Slice.join 14447
        GP014P067S03.range310_18
        (Slice.join 14499
        GP014P067S04.range310_19
        GP014P067S04.range310_20))
        (Slice.join 14695
        (Slice.join 14619
        GP014P067S04.range310_21
        GP014P067S04.range310_22)
        (Slice.join 14795
        GP014P067S04.range310_23
        GP014P067S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 14 67 :=
    (Slice.join 14267
        (Slice.join 14131
        (Slice.join 14091
        GP014P067S05.range410_0
        GP014P067S05.range410_1)
        (Slice.join 14175
        GP014P067S05.range410_2
        (Slice.join 14219
        GP014P067S05.range410_3
        GP014P067S05.range410_4)))
        (Slice.join 14447
        (Slice.join 14319
        GP014P067S06.range410_5
        (Slice.join 14379
        GP014P067S06.range410_6
        GP014P067S06.range410_7))
        (Slice.join 14531
        GP014P067S06.range410_8
        (Slice.join 14651
        GP014P067S06.range410_9
        GP014P067S06.range410_10))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP014P067Done
