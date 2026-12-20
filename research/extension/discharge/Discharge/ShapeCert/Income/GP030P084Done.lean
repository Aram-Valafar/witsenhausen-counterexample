import Discharge.ShapeCert.Income.GP030P084S00
import Discharge.ShapeCert.Income.GP030P084S01
import Discharge.ShapeCert.Income.GP030P084S02
import Discharge.ShapeCert.Income.GP030P084S03
import Discharge.ShapeCert.Income.GP030P084S04
import Discharge.ShapeCert.Income.GP030P084S05
import Discharge.ShapeCert.Income.GP030P084S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P084Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 30 84 :=
    GP030P084S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 30 84 :=
    (Slice.join 30907
        (Slice.join 30683
        (Slice.join 30487
        (Slice.join 30387
        GP030P084S00.range310_0
        GP030P084S00.range310_1)
        (Slice.join 30563
        GP030P084S00.range310_2
        (Slice.join 30627
        GP030P084S00.range310_3
        GP030P084S00.range310_4)))
        (Slice.join 30783
        (Slice.join 30735
        GP030P084S01.range310_5
        GP030P084S01.range310_6)
        (Slice.join 30827
        GP030P084S01.range310_7
        (Slice.join 30867
        GP030P084S01.range310_8
        GP030P084S01.range310_9))))
        (Slice.join 31075
        (Slice.join 30979
        (Slice.join 30943
        GP030P084S02.range310_10
        GP030P084S02.range310_11)
        (Slice.join 31011
        GP030P084S02.range310_12
        (Slice.join 31043
        GP030P084S02.range310_13
        GP030P084S02.range310_14)))
        (Slice.join 31163
        (Slice.join 31107
        GP030P084S03.range310_15
        (Slice.join 31135
        GP030P084S03.range310_16
        GP030P084S03.range310_17))
        (Slice.join 31191
        GP030P084S03.range310_18
        (Slice.join 31219
        GP030P084S03.range310_19
        GP030P084S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 84 :=
    (Slice.join 30991
        (Slice.join 30819
        (Slice.join 30639
        GP030P084S04.range410_0
        (Slice.join 30739
        GP030P084S04.range410_1
        GP030P084S04.range410_2))
        (Slice.join 30883
        GP030P084S04.range410_3
        (Slice.join 30939
        GP030P084S04.range410_4
        GP030P084S05.range410_5)))
        (Slice.join 31123
        (Slice.join 31039
        GP030P084S05.range410_6
        (Slice.join 31083
        GP030P084S05.range410_7
        GP030P084S05.range410_8))
        (Slice.join 31163
        GP030P084S05.range410_9
        (Slice.join 31199
        GP030P084S06.range410_10
        GP030P084S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P084Done
