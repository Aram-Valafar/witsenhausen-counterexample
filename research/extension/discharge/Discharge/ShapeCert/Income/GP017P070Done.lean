import Discharge.ShapeCert.Income.GP017P070S00
import Discharge.ShapeCert.Income.GP017P070S01
import Discharge.ShapeCert.Income.GP017P070S02
import Discharge.ShapeCert.Income.GP017P070S03
import Discharge.ShapeCert.Income.GP017P070S04
import Discharge.ShapeCert.Income.GP017P070S05
import Discharge.ShapeCert.Income.GP017P070S06
import Discharge.ShapeCert.Income.GP017P070S07
import Discharge.ShapeCert.Income.GP017P070S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 17 70 :=
    GP017P070S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 17 70 :=
    GP017P070S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 17 70 :=
    (Slice.join 17243
        (Slice.join 17063
        (Slice.join 16979
        (Slice.join 16923
        GP017P070S00.range310_0
        (Slice.join 16951
        GP017P070S00.range310_1
        GP017P070S00.range310_2))
        (Slice.join 17007
        GP017P070S00.range310_3
        (Slice.join 17035
        GP017P070S01.range310_4
        GP017P070S01.range310_5)))
        (Slice.join 17147
        (Slice.join 17091
        GP017P070S01.range310_6
        (Slice.join 17119
        GP017P070S01.range310_7
        GP017P070S01.range310_8))
        (Slice.join 17179
        GP017P070S02.range310_9
        (Slice.join 17211
        GP017P070S02.range310_10
        GP017P070S02.range310_11))))
        (Slice.join 17471
        (Slice.join 17347
        (Slice.join 17275
        GP017P070S02.range310_12
        (Slice.join 17311
        GP017P070S02.range310_13
        GP017P070S03.range310_14))
        (Slice.join 17387
        GP017P070S03.range310_15
        (Slice.join 17427
        GP017P070S03.range310_16
        GP017P070S03.range310_17)))
        (Slice.join 17627
        (Slice.join 17519
        GP017P070S03.range310_18
        (Slice.join 17571
        GP017P070S04.range310_19
        GP017P070S04.range310_20))
        (Slice.join 17767
        (Slice.join 17691
        GP017P070S04.range310_21
        GP017P070S04.range310_22)
        (Slice.join 17867
        GP017P070S04.range310_23
        GP017P070S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 17 70 :=
    (Slice.join 17227
        (Slice.join 17039
        (Slice.join 16967
        (Slice.join 16931
        GP017P070S05.range410_0
        GP017P070S05.range410_1)
        (Slice.join 17003
        GP017P070S05.range410_2
        GP017P070S05.range410_3))
        (Slice.join 17111
        (Slice.join 17075
        GP017P070S05.range410_4
        GP017P070S06.range410_5)
        (Slice.join 17147
        GP017P070S06.range410_6
        (Slice.join 17187
        GP017P070S06.range410_7
        GP017P070S06.range410_8))))
        (Slice.join 17427
        (Slice.join 17319
        (Slice.join 17271
        GP017P070S06.range410_9
        GP017P070S07.range410_10)
        (Slice.join 17371
        GP017P070S07.range410_11
        GP017P070S07.range410_12))
        (Slice.join 17567
        (Slice.join 17491
        GP017P070S07.range410_13
        GP017P070S07.range410_14)
        (Slice.join 17667
        GP017P070S07.range410_15
        (Slice.join 17871
        GP017P070S08.range410_16
        GP017P070S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP017P070Done
