import Discharge.ShapeCert.Income.GP029P083S00
import Discharge.ShapeCert.Income.GP029P083S01
import Discharge.ShapeCert.Income.GP029P083S02
import Discharge.ShapeCert.Income.GP029P083S03
import Discharge.ShapeCert.Income.GP029P083S04
import Discharge.ShapeCert.Income.GP029P083S05
import Discharge.ShapeCert.Income.GP029P083S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P083Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 29 83 :=
    GP029P083S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 83 :=
    (Slice.join 29883
        (Slice.join 29659
        (Slice.join 29463
        (Slice.join 29363
        GP029P083S00.range310_0
        GP029P083S00.range310_1)
        (Slice.join 29539
        GP029P083S00.range310_2
        (Slice.join 29603
        GP029P083S00.range310_3
        GP029P083S00.range310_4)))
        (Slice.join 29759
        (Slice.join 29711
        GP029P083S01.range310_5
        GP029P083S01.range310_6)
        (Slice.join 29803
        GP029P083S01.range310_7
        (Slice.join 29843
        GP029P083S01.range310_8
        GP029P083S01.range310_9))))
        (Slice.join 30051
        (Slice.join 29955
        (Slice.join 29919
        GP029P083S02.range310_10
        GP029P083S02.range310_11)
        (Slice.join 29987
        GP029P083S02.range310_12
        (Slice.join 30019
        GP029P083S02.range310_13
        GP029P083S02.range310_14)))
        (Slice.join 30139
        (Slice.join 30083
        GP029P083S03.range310_15
        (Slice.join 30111
        GP029P083S03.range310_16
        GP029P083S03.range310_17))
        (Slice.join 30167
        GP029P083S03.range310_18
        (Slice.join 30195
        GP029P083S03.range310_19
        GP029P083S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 83 :=
    (Slice.join 29967
        (Slice.join 29795
        (Slice.join 29615
        GP029P083S04.range410_0
        (Slice.join 29715
        GP029P083S04.range410_1
        GP029P083S04.range410_2))
        (Slice.join 29859
        GP029P083S04.range410_3
        (Slice.join 29915
        GP029P083S04.range410_4
        GP029P083S05.range410_5)))
        (Slice.join 30099
        (Slice.join 30015
        GP029P083S05.range410_6
        (Slice.join 30059
        GP029P083S05.range410_7
        GP029P083S05.range410_8))
        (Slice.join 30139
        GP029P083S05.range410_9
        (Slice.join 30175
        GP029P083S06.range410_10
        GP029P083S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P083Done
