import Discharge.ShapeCert.Income.GP039P093S00
import Discharge.ShapeCert.Income.GP039P093S01
import Discharge.ShapeCert.Income.GP039P093S02
import Discharge.ShapeCert.Income.GP039P093S03
import Discharge.ShapeCert.Income.GP039P093S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P093Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 39 93 :=
    GP039P093S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 93 :=
    (Slice.join 40123
        (Slice.join 39899
        (Slice.join 39703
        (Slice.join 39603
        GP039P093S00.range310_0
        GP039P093S00.range310_1)
        (Slice.join 39779
        GP039P093S00.range310_2
        (Slice.join 39843
        GP039P093S00.range310_3
        GP039P093S00.range310_4)))
        (Slice.join 39999
        (Slice.join 39951
        GP039P093S01.range310_5
        GP039P093S01.range310_6)
        (Slice.join 40043
        GP039P093S01.range310_7
        (Slice.join 40083
        GP039P093S01.range310_8
        GP039P093S01.range310_9))))
        (Slice.join 40291
        (Slice.join 40195
        (Slice.join 40159
        GP039P093S02.range310_10
        GP039P093S02.range310_11)
        (Slice.join 40227
        GP039P093S02.range310_12
        (Slice.join 40259
        GP039P093S02.range310_13
        GP039P093S02.range310_14)))
        (Slice.join 40379
        (Slice.join 40323
        GP039P093S03.range310_15
        (Slice.join 40351
        GP039P093S03.range310_16
        GP039P093S03.range310_17))
        (Slice.join 40407
        GP039P093S03.range310_18
        (Slice.join 40435
        GP039P093S03.range310_19
        GP039P093S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 93 :=
    (Slice.join 39859
        GP039P093S04.range410_0
        GP039P093S04.range410_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P093Done
