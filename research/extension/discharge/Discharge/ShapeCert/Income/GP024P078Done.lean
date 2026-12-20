import Discharge.ShapeCert.Income.GP024P078S00
import Discharge.ShapeCert.Income.GP024P078S01
import Discharge.ShapeCert.Income.GP024P078S02
import Discharge.ShapeCert.Income.GP024P078S03
import Discharge.ShapeCert.Income.GP024P078S04
import Discharge.ShapeCert.Income.GP024P078S05
import Discharge.ShapeCert.Income.GP024P078S06
import Discharge.ShapeCert.Income.GP024P078S07
import Discharge.ShapeCert.Income.GP024P078S08
import Discharge.ShapeCert.Income.GP024P078S09
import Discharge.ShapeCert.Income.GP024P078S10
import Discharge.ShapeCert.Income.GP024P078S11

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 24 78 :=
    GP024P078S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 24 78 :=
    (Slice.join 24763
        (Slice.join 24539
        (Slice.join 24343
        (Slice.join 24243
        GP024P078S00.range310_0
        GP024P078S00.range310_1)
        (Slice.join 24419
        GP024P078S00.range310_2
        (Slice.join 24483
        GP024P078S00.range310_3
        GP024P078S00.range310_4)))
        (Slice.join 24639
        (Slice.join 24591
        GP024P078S01.range310_5
        GP024P078S01.range310_6)
        (Slice.join 24683
        GP024P078S01.range310_7
        (Slice.join 24723
        GP024P078S01.range310_8
        GP024P078S01.range310_9))))
        (Slice.join 24931
        (Slice.join 24835
        (Slice.join 24799
        GP024P078S02.range310_10
        GP024P078S02.range310_11)
        (Slice.join 24867
        GP024P078S02.range310_12
        (Slice.join 24899
        GP024P078S02.range310_13
        GP024P078S02.range310_14)))
        (Slice.join 25019
        (Slice.join 24963
        GP024P078S03.range310_15
        (Slice.join 24991
        GP024P078S03.range310_16
        GP024P078S03.range310_17))
        (Slice.join 25047
        GP024P078S03.range310_18
        (Slice.join 25075
        GP024P078S03.range310_19
        GP024P078S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 24 78 :=
    (Slice.join 24847
        (Slice.join 24675
        (Slice.join 24495
        GP024P078S04.range410_0
        (Slice.join 24595
        GP024P078S04.range410_1
        GP024P078S04.range410_2))
        (Slice.join 24739
        GP024P078S04.range410_3
        (Slice.join 24795
        GP024P078S04.range410_4
        GP024P078S05.range410_5)))
        (Slice.join 24979
        (Slice.join 24895
        GP024P078S05.range410_6
        (Slice.join 24939
        GP024P078S05.range410_7
        GP024P078S05.range410_8))
        (Slice.join 25019
        GP024P078S05.range410_9
        (Slice.join 25055
        GP024P078S06.range410_10
        GP024P078S06.range410_11))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 24 78 :=
    (Slice.join 24917
        (Slice.join 24826
        (Slice.join 24787
        (Slice.join 24755
        GP024P078S06.range510_0
        (Slice.join 24772
        GP024P078S06.range510_1
        GP024P078S06.range510_2))
        (Slice.join 24800
        GP024P078S06.range510_3
        (Slice.join 24813
        GP024P078S07.range510_4
        GP024P078S07.range510_5)))
        (Slice.join 24865
        (Slice.join 24839
        GP024P078S07.range510_6
        (Slice.join 24852
        GP024P078S07.range510_7
        GP024P078S07.range510_8))
        (Slice.join 24891
        (Slice.join 24878
        GP024P078S08.range510_9
        GP024P078S08.range510_10)
        (Slice.join 24904
        GP024P078S08.range510_11
        GP024P078S08.range510_12))))
        (Slice.join 25008
        (Slice.join 24956
        (Slice.join 24930
        GP024P078S08.range510_13
        (Slice.join 24943
        GP024P078S09.range510_14
        GP024P078S09.range510_15))
        (Slice.join 24982
        (Slice.join 24969
        GP024P078S09.range510_16
        GP024P078S09.range510_17)
        (Slice.join 24995
        GP024P078S09.range510_18
        GP024P078S10.range510_19)))
        (Slice.join 25047
        (Slice.join 25021
        GP024P078S10.range510_20
        (Slice.join 25034
        GP024P078S10.range510_21
        GP024P078S10.range510_22))
        (Slice.join 25073
        (Slice.join 25060
        GP024P078S10.range510_23
        GP024P078S11.range510_24)
        (Slice.join 25086
        GP024P078S11.range510_25
        GP024P078S11.range510_26)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP024P078Done
