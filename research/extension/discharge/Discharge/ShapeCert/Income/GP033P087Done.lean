import Discharge.ShapeCert.Income.GP033P087S00
import Discharge.ShapeCert.Income.GP033P087S01
import Discharge.ShapeCert.Income.GP033P087S02
import Discharge.ShapeCert.Income.GP033P087S03
import Discharge.ShapeCert.Income.GP033P087S04
import Discharge.ShapeCert.Income.GP033P087S05
import Discharge.ShapeCert.Income.GP033P087S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P087Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 33 87 :=
    GP033P087S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 33 87 :=
    (Slice.join 33979
        (Slice.join 33755
        (Slice.join 33559
        (Slice.join 33459
        GP033P087S00.range310_0
        GP033P087S00.range310_1)
        (Slice.join 33635
        GP033P087S00.range310_2
        (Slice.join 33699
        GP033P087S00.range310_3
        GP033P087S00.range310_4)))
        (Slice.join 33855
        (Slice.join 33807
        GP033P087S01.range310_5
        GP033P087S01.range310_6)
        (Slice.join 33899
        GP033P087S01.range310_7
        (Slice.join 33939
        GP033P087S01.range310_8
        GP033P087S01.range310_9))))
        (Slice.join 34147
        (Slice.join 34051
        (Slice.join 34015
        GP033P087S02.range310_10
        GP033P087S02.range310_11)
        (Slice.join 34083
        GP033P087S02.range310_12
        (Slice.join 34115
        GP033P087S02.range310_13
        GP033P087S02.range310_14)))
        (Slice.join 34235
        (Slice.join 34179
        GP033P087S03.range310_15
        (Slice.join 34207
        GP033P087S03.range310_16
        GP033P087S03.range310_17))
        (Slice.join 34263
        GP033P087S03.range310_18
        (Slice.join 34291
        GP033P087S03.range310_19
        GP033P087S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 33 87 :=
    (Slice.join 34063
        (Slice.join 33891
        (Slice.join 33711
        GP033P087S04.range410_0
        (Slice.join 33811
        GP033P087S04.range410_1
        GP033P087S04.range410_2))
        (Slice.join 33955
        GP033P087S04.range410_3
        (Slice.join 34011
        GP033P087S04.range410_4
        GP033P087S05.range410_5)))
        (Slice.join 34195
        (Slice.join 34111
        GP033P087S05.range410_6
        (Slice.join 34155
        GP033P087S05.range410_7
        GP033P087S05.range410_8))
        (Slice.join 34235
        GP033P087S05.range410_9
        (Slice.join 34271
        GP033P087S06.range410_10
        GP033P087S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP033P087Done
