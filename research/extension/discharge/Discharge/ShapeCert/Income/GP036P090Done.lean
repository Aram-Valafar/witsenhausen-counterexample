import Discharge.ShapeCert.Income.GP036P090S00
import Discharge.ShapeCert.Income.GP036P090S01
import Discharge.ShapeCert.Income.GP036P090S02
import Discharge.ShapeCert.Income.GP036P090S03
import Discharge.ShapeCert.Income.GP036P090S04
import Discharge.ShapeCert.Income.GP036P090S05
import Discharge.ShapeCert.Income.GP036P090S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P090Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 36 90 :=
    GP036P090S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 36 90 :=
    (Slice.join 37051
        (Slice.join 36827
        (Slice.join 36631
        (Slice.join 36531
        GP036P090S00.range310_0
        GP036P090S00.range310_1)
        (Slice.join 36707
        GP036P090S00.range310_2
        (Slice.join 36771
        GP036P090S00.range310_3
        GP036P090S00.range310_4)))
        (Slice.join 36927
        (Slice.join 36879
        GP036P090S01.range310_5
        GP036P090S01.range310_6)
        (Slice.join 36971
        GP036P090S01.range310_7
        (Slice.join 37011
        GP036P090S01.range310_8
        GP036P090S01.range310_9))))
        (Slice.join 37219
        (Slice.join 37123
        (Slice.join 37087
        GP036P090S02.range310_10
        GP036P090S02.range310_11)
        (Slice.join 37155
        GP036P090S02.range310_12
        (Slice.join 37187
        GP036P090S02.range310_13
        GP036P090S02.range310_14)))
        (Slice.join 37307
        (Slice.join 37251
        GP036P090S03.range310_15
        (Slice.join 37279
        GP036P090S03.range310_16
        GP036P090S03.range310_17))
        (Slice.join 37335
        GP036P090S03.range310_18
        (Slice.join 37363
        GP036P090S03.range310_19
        GP036P090S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 36 90 :=
    (Slice.join 37135
        (Slice.join 36963
        (Slice.join 36783
        GP036P090S04.range410_0
        (Slice.join 36883
        GP036P090S04.range410_1
        GP036P090S04.range410_2))
        (Slice.join 37027
        GP036P090S04.range410_3
        (Slice.join 37083
        GP036P090S04.range410_4
        GP036P090S05.range410_5)))
        (Slice.join 37267
        (Slice.join 37183
        GP036P090S05.range410_6
        (Slice.join 37227
        GP036P090S05.range410_7
        GP036P090S05.range410_8))
        (Slice.join 37307
        GP036P090S05.range410_9
        (Slice.join 37343
        GP036P090S06.range410_10
        GP036P090S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP036P090Done
