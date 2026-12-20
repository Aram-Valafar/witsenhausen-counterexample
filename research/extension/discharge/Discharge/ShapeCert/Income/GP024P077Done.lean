import Discharge.ShapeCert.Income.GP024P077S00
import Discharge.ShapeCert.Income.GP024P077S01
import Discharge.ShapeCert.Income.GP024P077S02
import Discharge.ShapeCert.Income.GP024P077S03
import Discharge.ShapeCert.Income.GP024P077S04
import Discharge.ShapeCert.Income.GP024P077S05
import Discharge.ShapeCert.Income.GP024P077S06
import Discharge.ShapeCert.Income.GP024P077S07
import Discharge.ShapeCert.Income.GP024P077S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P077Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 24 77 :=
    GP024P077S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 24 77 :=
    (Slice.join 24411
        (Slice.join 24231
        (Slice.join 24147
        (Slice.join 24091
        GP024P077S00.range310_0
        (Slice.join 24119
        GP024P077S00.range310_1
        GP024P077S00.range310_2))
        (Slice.join 24175
        GP024P077S00.range310_3
        (Slice.join 24203
        GP024P077S00.range310_4
        GP024P077S01.range310_5)))
        (Slice.join 24315
        (Slice.join 24259
        GP024P077S01.range310_6
        (Slice.join 24287
        GP024P077S01.range310_7
        GP024P077S01.range310_8))
        (Slice.join 24347
        GP024P077S01.range310_9
        (Slice.join 24379
        GP024P077S02.range310_10
        GP024P077S02.range310_11))))
        (Slice.join 24639
        (Slice.join 24515
        (Slice.join 24443
        GP024P077S02.range310_12
        (Slice.join 24479
        GP024P077S02.range310_13
        GP024P077S02.range310_14))
        (Slice.join 24555
        GP024P077S03.range310_15
        (Slice.join 24595
        GP024P077S03.range310_16
        GP024P077S03.range310_17)))
        (Slice.join 24795
        (Slice.join 24687
        GP024P077S03.range310_18
        (Slice.join 24739
        GP024P077S03.range310_19
        GP024P077S04.range310_20))
        (Slice.join 24935
        (Slice.join 24859
        GP024P077S04.range310_21
        GP024P077S04.range310_22)
        (Slice.join 25035
        GP024P077S04.range310_23
        GP024P077S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 77 :=
    (Slice.join 24395
        (Slice.join 24207
        (Slice.join 24135
        (Slice.join 24099
        GP024P077S04.range410_0
        GP024P077S05.range410_1)
        (Slice.join 24171
        GP024P077S05.range410_2
        GP024P077S05.range410_3))
        (Slice.join 24279
        (Slice.join 24243
        GP024P077S05.range410_4
        GP024P077S05.range410_5)
        (Slice.join 24315
        GP024P077S06.range410_6
        (Slice.join 24355
        GP024P077S06.range410_7
        GP024P077S06.range410_8))))
        (Slice.join 24595
        (Slice.join 24487
        (Slice.join 24439
        GP024P077S06.range410_9
        GP024P077S06.range410_10)
        (Slice.join 24539
        GP024P077S07.range410_11
        GP024P077S07.range410_12))
        (Slice.join 24735
        (Slice.join 24659
        GP024P077S07.range410_13
        GP024P077S07.range410_14)
        (Slice.join 24835
        GP024P077S07.range410_15
        (Slice.join 25039
        GP024P077S07.range410_16
        GP024P077S08.range410_17)))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 77 :=
    GP024P077S08.range510_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P077Done
