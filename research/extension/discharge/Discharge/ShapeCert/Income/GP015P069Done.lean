import Discharge.ShapeCert.Income.GP015P069S00
import Discharge.ShapeCert.Income.GP015P069S01
import Discharge.ShapeCert.Income.GP015P069S02
import Discharge.ShapeCert.Income.GP015P069S03
import Discharge.ShapeCert.Income.GP015P069S04
import Discharge.ShapeCert.Income.GP015P069S05
import Discharge.ShapeCert.Income.GP015P069S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P069Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 15 69 :=
    GP015P069S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 15 69 :=
    GP015P069S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 15 69 :=
    (Slice.join 15547
        (Slice.join 15323
        (Slice.join 15127
        (Slice.join 15027
        GP015P069S00.range310_0
        GP015P069S00.range310_1)
        (Slice.join 15203
        GP015P069S00.range310_2
        (Slice.join 15267
        GP015P069S00.range310_3
        GP015P069S00.range310_4)))
        (Slice.join 15423
        (Slice.join 15375
        GP015P069S01.range310_5
        GP015P069S01.range310_6)
        (Slice.join 15467
        GP015P069S01.range310_7
        (Slice.join 15507
        GP015P069S01.range310_8
        GP015P069S01.range310_9))))
        (Slice.join 15715
        (Slice.join 15619
        (Slice.join 15583
        GP015P069S02.range310_10
        GP015P069S02.range310_11)
        (Slice.join 15651
        GP015P069S02.range310_12
        (Slice.join 15683
        GP015P069S02.range310_13
        GP015P069S02.range310_14)))
        (Slice.join 15803
        (Slice.join 15747
        GP015P069S03.range310_15
        (Slice.join 15775
        GP015P069S03.range310_16
        GP015P069S03.range310_17))
        (Slice.join 15831
        GP015P069S03.range310_18
        (Slice.join 15859
        GP015P069S03.range310_19
        GP015P069S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 15 69 :=
    (Slice.join 15631
        (Slice.join 15459
        (Slice.join 15279
        GP015P069S04.range410_0
        (Slice.join 15379
        GP015P069S04.range410_1
        GP015P069S04.range410_2))
        (Slice.join 15523
        GP015P069S04.range410_3
        (Slice.join 15579
        GP015P069S04.range410_4
        GP015P069S05.range410_5)))
        (Slice.join 15763
        (Slice.join 15679
        GP015P069S05.range410_6
        (Slice.join 15723
        GP015P069S05.range410_7
        GP015P069S05.range410_8))
        (Slice.join 15803
        GP015P069S05.range410_9
        (Slice.join 15839
        GP015P069S06.range410_10
        GP015P069S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP015P069Done
