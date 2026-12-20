import Discharge.ShapeCert.Income.GP025P079S00
import Discharge.ShapeCert.Income.GP025P079S01
import Discharge.ShapeCert.Income.GP025P079S02
import Discharge.ShapeCert.Income.GP025P079S03
import Discharge.ShapeCert.Income.GP025P079S04
import Discharge.ShapeCert.Income.GP025P079S05
import Discharge.ShapeCert.Income.GP025P079S06
import Discharge.ShapeCert.Income.GP025P079S07
import Discharge.ShapeCert.Income.GP025P079S08
import Discharge.ShapeCert.Income.GP025P079S09
import Discharge.ShapeCert.Income.GP025P079S10
import Discharge.ShapeCert.Income.GP025P079S11

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 25 79 :=
    GP025P079S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 25 79 :=
    (Slice.join 25787
        (Slice.join 25563
        (Slice.join 25367
        (Slice.join 25267
        GP025P079S00.range310_0
        GP025P079S00.range310_1)
        (Slice.join 25443
        GP025P079S00.range310_2
        (Slice.join 25507
        GP025P079S00.range310_3
        GP025P079S00.range310_4)))
        (Slice.join 25663
        (Slice.join 25615
        GP025P079S01.range310_5
        GP025P079S01.range310_6)
        (Slice.join 25707
        GP025P079S01.range310_7
        (Slice.join 25747
        GP025P079S01.range310_8
        GP025P079S01.range310_9))))
        (Slice.join 25955
        (Slice.join 25859
        (Slice.join 25823
        GP025P079S02.range310_10
        GP025P079S02.range310_11)
        (Slice.join 25891
        GP025P079S02.range310_12
        (Slice.join 25923
        GP025P079S02.range310_13
        GP025P079S02.range310_14)))
        (Slice.join 26043
        (Slice.join 25987
        GP025P079S03.range310_15
        (Slice.join 26015
        GP025P079S03.range310_16
        GP025P079S03.range310_17))
        (Slice.join 26071
        GP025P079S03.range310_18
        (Slice.join 26099
        GP025P079S03.range310_19
        GP025P079S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 79 :=
    (Slice.join 25871
        (Slice.join 25699
        (Slice.join 25519
        GP025P079S04.range410_0
        (Slice.join 25619
        GP025P079S04.range410_1
        GP025P079S04.range410_2))
        (Slice.join 25763
        GP025P079S04.range410_3
        (Slice.join 25819
        GP025P079S04.range410_4
        GP025P079S05.range410_5)))
        (Slice.join 26003
        (Slice.join 25919
        GP025P079S05.range410_6
        (Slice.join 25963
        GP025P079S05.range410_7
        GP025P079S05.range410_8))
        (Slice.join 26043
        GP025P079S05.range410_9
        (Slice.join 26079
        GP025P079S06.range410_10
        GP025P079S06.range410_11))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 79 :=
    (Slice.join 25929
        (Slice.join 25838
        (Slice.join 25782
        (Slice.join 25737
        GP025P079S06.range510_0
        (Slice.join 25762
        GP025P079S06.range510_1
        GP025P079S06.range510_2))
        (Slice.join 25812
        (Slice.join 25798
        GP025P079S06.range510_3
        GP025P079S07.range510_4)
        (Slice.join 25825
        GP025P079S07.range510_5
        GP025P079S07.range510_6)))
        (Slice.join 25877
        (Slice.join 25851
        GP025P079S07.range510_7
        (Slice.join 25864
        GP025P079S07.range510_8
        GP025P079S08.range510_9))
        (Slice.join 25903
        (Slice.join 25890
        GP025P079S08.range510_10
        GP025P079S08.range510_11)
        (Slice.join 25916
        GP025P079S08.range510_12
        GP025P079S08.range510_13))))
        (Slice.join 26020
        (Slice.join 25968
        (Slice.join 25942
        GP025P079S09.range510_14
        (Slice.join 25955
        GP025P079S09.range510_15
        GP025P079S09.range510_16))
        (Slice.join 25994
        (Slice.join 25981
        GP025P079S09.range510_17
        GP025P079S09.range510_18)
        (Slice.join 26007
        GP025P079S10.range510_19
        GP025P079S10.range510_20)))
        (Slice.join 26059
        (Slice.join 26033
        GP025P079S10.range510_21
        (Slice.join 26046
        GP025P079S10.range510_22
        GP025P079S10.range510_23))
        (Slice.join 26085
        (Slice.join 26072
        GP025P079S11.range510_24
        GP025P079S11.range510_25)
        (Slice.join 26098
        GP025P079S11.range510_26
        GP025P079S11.range510_27)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P079Done
