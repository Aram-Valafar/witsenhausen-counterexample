import Discharge.ShapeCert.Income.GP029P082S00
import Discharge.ShapeCert.Income.GP029P082S01
import Discharge.ShapeCert.Income.GP029P082S02
import Discharge.ShapeCert.Income.GP029P082S03
import Discharge.ShapeCert.Income.GP029P082S04
import Discharge.ShapeCert.Income.GP029P082S05
import Discharge.ShapeCert.Income.GP029P082S06
import Discharge.ShapeCert.Income.GP029P082S07
import Discharge.ShapeCert.Income.GP029P082S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 29 82 :=
    GP029P082S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 29 82 :=
    (Slice.join 29531
        (Slice.join 29351
        (Slice.join 29267
        (Slice.join 29211
        GP029P082S00.range310_0
        (Slice.join 29239
        GP029P082S00.range310_1
        GP029P082S00.range310_2))
        (Slice.join 29295
        GP029P082S00.range310_3
        (Slice.join 29323
        GP029P082S00.range310_4
        GP029P082S01.range310_5)))
        (Slice.join 29435
        (Slice.join 29379
        GP029P082S01.range310_6
        (Slice.join 29407
        GP029P082S01.range310_7
        GP029P082S01.range310_8))
        (Slice.join 29467
        GP029P082S01.range310_9
        (Slice.join 29499
        GP029P082S02.range310_10
        GP029P082S02.range310_11))))
        (Slice.join 29759
        (Slice.join 29635
        (Slice.join 29563
        GP029P082S02.range310_12
        (Slice.join 29599
        GP029P082S02.range310_13
        GP029P082S02.range310_14))
        (Slice.join 29675
        GP029P082S03.range310_15
        (Slice.join 29715
        GP029P082S03.range310_16
        GP029P082S03.range310_17)))
        (Slice.join 29915
        (Slice.join 29807
        GP029P082S03.range310_18
        (Slice.join 29859
        GP029P082S03.range310_19
        GP029P082S04.range310_20))
        (Slice.join 30055
        (Slice.join 29979
        GP029P082S04.range310_21
        GP029P082S04.range310_22)
        (Slice.join 30155
        GP029P082S04.range310_23
        GP029P082S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 29 82 :=
    (Slice.join 29515
        (Slice.join 29327
        (Slice.join 29255
        (Slice.join 29219
        GP029P082S04.range410_0
        GP029P082S05.range410_1)
        (Slice.join 29291
        GP029P082S05.range410_2
        GP029P082S05.range410_3))
        (Slice.join 29399
        (Slice.join 29363
        GP029P082S05.range410_4
        GP029P082S05.range410_5)
        (Slice.join 29435
        GP029P082S06.range410_6
        (Slice.join 29475
        GP029P082S06.range410_7
        GP029P082S06.range410_8))))
        (Slice.join 29715
        (Slice.join 29607
        (Slice.join 29559
        GP029P082S06.range410_9
        GP029P082S06.range410_10)
        (Slice.join 29659
        GP029P082S07.range410_11
        GP029P082S07.range410_12))
        (Slice.join 29855
        (Slice.join 29779
        GP029P082S07.range410_13
        GP029P082S07.range410_14)
        (Slice.join 29955
        GP029P082S07.range410_15
        (Slice.join 30159
        GP029P082S07.range410_16
        GP029P082S08.range410_17)))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 29 82 :=
    (Slice.join 29209
        (Slice.join 29196
        GP029P082S08.range510_0
        GP029P082S08.range510_1)
        (Slice.join 29222
        GP029P082S08.range510_2
        (Slice.join 29235
        GP029P082S08.range510_3
        GP029P082S08.range510_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP029P082Done
