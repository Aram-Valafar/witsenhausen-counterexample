import Discharge.ShapeCert.Income.GP021P074S00
import Discharge.ShapeCert.Income.GP021P074S01
import Discharge.ShapeCert.Income.GP021P074S02
import Discharge.ShapeCert.Income.GP021P074S03
import Discharge.ShapeCert.Income.GP021P074S04
import Discharge.ShapeCert.Income.GP021P074S05
import Discharge.ShapeCert.Income.GP021P074S06
import Discharge.ShapeCert.Income.GP021P074S07
import Discharge.ShapeCert.Income.GP021P074S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P074Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 21 74 :=
    GP021P074S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 21 74 :=
    (Slice.join 21339
        (Slice.join 21159
        (Slice.join 21075
        (Slice.join 21019
        GP021P074S00.range310_0
        (Slice.join 21047
        GP021P074S00.range310_1
        GP021P074S00.range310_2))
        (Slice.join 21103
        GP021P074S00.range310_3
        (Slice.join 21131
        GP021P074S00.range310_4
        GP021P074S01.range310_5)))
        (Slice.join 21243
        (Slice.join 21187
        GP021P074S01.range310_6
        (Slice.join 21215
        GP021P074S01.range310_7
        GP021P074S01.range310_8))
        (Slice.join 21275
        GP021P074S01.range310_9
        (Slice.join 21307
        GP021P074S02.range310_10
        GP021P074S02.range310_11))))
        (Slice.join 21567
        (Slice.join 21443
        (Slice.join 21371
        GP021P074S02.range310_12
        (Slice.join 21407
        GP021P074S02.range310_13
        GP021P074S02.range310_14))
        (Slice.join 21483
        GP021P074S03.range310_15
        (Slice.join 21523
        GP021P074S03.range310_16
        GP021P074S03.range310_17)))
        (Slice.join 21723
        (Slice.join 21615
        GP021P074S03.range310_18
        (Slice.join 21667
        GP021P074S03.range310_19
        GP021P074S04.range310_20))
        (Slice.join 21863
        (Slice.join 21787
        GP021P074S04.range310_21
        GP021P074S04.range310_22)
        (Slice.join 21963
        GP021P074S04.range310_23
        GP021P074S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 21 74 :=
    (Slice.join 21323
        (Slice.join 21135
        (Slice.join 21063
        (Slice.join 21027
        GP021P074S04.range410_0
        GP021P074S05.range410_1)
        (Slice.join 21099
        GP021P074S05.range410_2
        GP021P074S05.range410_3))
        (Slice.join 21207
        (Slice.join 21171
        GP021P074S05.range410_4
        GP021P074S05.range410_5)
        (Slice.join 21243
        GP021P074S06.range410_6
        (Slice.join 21283
        GP021P074S06.range410_7
        GP021P074S06.range410_8))))
        (Slice.join 21523
        (Slice.join 21415
        (Slice.join 21367
        GP021P074S06.range410_9
        GP021P074S06.range410_10)
        (Slice.join 21467
        GP021P074S07.range410_11
        GP021P074S07.range410_12))
        (Slice.join 21663
        (Slice.join 21587
        GP021P074S07.range410_13
        GP021P074S07.range410_14)
        (Slice.join 21763
        GP021P074S07.range410_15
        (Slice.join 21967
        GP021P074S07.range410_16
        GP021P074S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP021P074Done
