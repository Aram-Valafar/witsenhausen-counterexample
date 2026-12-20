import Discharge.ShapeCert.Income.GP013P066S00
import Discharge.ShapeCert.Income.GP013P066S01
import Discharge.ShapeCert.Income.GP013P066S02
import Discharge.ShapeCert.Income.GP013P066S03
import Discharge.ShapeCert.Income.GP013P066S04
import Discharge.ShapeCert.Income.GP013P066S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 13 66 :=
    GP013P066S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 13 66 :=
    (Slice.join 13007
        (Slice.join 12879
        GP013P066S00.range110_0
        (Slice.join 12947
        GP013P066S00.range110_1
        GP013P066S00.range110_2))
        (Slice.join 13111
        (Slice.join 13059
        GP013P066S00.range110_3
        GP013P066S00.range110_4)
        (Slice.join 13163
        GP013P066S01.range110_5
        GP013P066S01.range110_6)))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 13 66 :=
    GP013P066S01.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 :=
    (Slice.join 13255
        (Slice.join 13087
        (Slice.join 12991
        (Slice.join 12959
        GP013P066S01.range310_0
        GP013P066S01.range310_1)
        (Slice.join 13023
        GP013P066S01.range310_2
        (Slice.join 13055
        GP013P066S02.range310_3
        GP013P066S02.range310_4)))
        (Slice.join 13151
        (Slice.join 13119
        GP013P066S02.range310_5
        GP013P066S02.range310_6)
        (Slice.join 13183
        GP013P066S02.range310_7
        (Slice.join 13219
        GP013P066S03.range310_8
        GP013P066S03.range310_9))))
        (Slice.join 13479
        (Slice.join 13335
        (Slice.join 13295
        GP013P066S03.range310_10
        GP013P066S03.range310_11)
        (Slice.join 13379
        GP013P066S03.range310_12
        (Slice.join 13427
        GP013P066S04.range310_13
        GP013P066S04.range310_14)))
        (Slice.join 13599
        (Slice.join 13535
        GP013P066S04.range310_15
        GP013P066S04.range310_16)
        (Slice.join 13679
        GP013P066S04.range310_17
        (Slice.join 13783
        GP013P066S04.range310_18
        GP013P066S05.range310_19)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066Done
