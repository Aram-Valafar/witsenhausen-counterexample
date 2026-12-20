import Discharge.ShapeCert.Income.GP026P080S00
import Discharge.ShapeCert.Income.GP026P080S01
import Discharge.ShapeCert.Income.GP026P080S02
import Discharge.ShapeCert.Income.GP026P080S03
import Discharge.ShapeCert.Income.GP026P080S04
import Discharge.ShapeCert.Income.GP026P080S05
import Discharge.ShapeCert.Income.GP026P080S06
import Discharge.ShapeCert.Income.GP026P080S07
import Discharge.ShapeCert.Income.GP026P080S08
import Discharge.ShapeCert.Income.GP026P080S09
import Discharge.ShapeCert.Income.GP026P080S10
import Discharge.ShapeCert.Income.GP026P080S11

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 26 80 :=
    GP026P080S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 26 80 :=
    (Slice.join 26811
        (Slice.join 26587
        (Slice.join 26391
        (Slice.join 26291
        GP026P080S00.range310_0
        GP026P080S00.range310_1)
        (Slice.join 26467
        GP026P080S00.range310_2
        (Slice.join 26531
        GP026P080S00.range310_3
        GP026P080S00.range310_4)))
        (Slice.join 26687
        (Slice.join 26639
        GP026P080S01.range310_5
        GP026P080S01.range310_6)
        (Slice.join 26731
        GP026P080S01.range310_7
        (Slice.join 26771
        GP026P080S01.range310_8
        GP026P080S01.range310_9))))
        (Slice.join 26979
        (Slice.join 26883
        (Slice.join 26847
        GP026P080S02.range310_10
        GP026P080S02.range310_11)
        (Slice.join 26915
        GP026P080S02.range310_12
        (Slice.join 26947
        GP026P080S02.range310_13
        GP026P080S02.range310_14)))
        (Slice.join 27067
        (Slice.join 27011
        GP026P080S03.range310_15
        (Slice.join 27039
        GP026P080S03.range310_16
        GP026P080S03.range310_17))
        (Slice.join 27095
        GP026P080S03.range310_18
        (Slice.join 27123
        GP026P080S03.range310_19
        GP026P080S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 26 80 :=
    (Slice.join 26895
        (Slice.join 26723
        (Slice.join 26543
        GP026P080S04.range410_0
        (Slice.join 26643
        GP026P080S04.range410_1
        GP026P080S04.range410_2))
        (Slice.join 26787
        GP026P080S04.range410_3
        (Slice.join 26843
        GP026P080S04.range410_4
        GP026P080S05.range410_5)))
        (Slice.join 27027
        (Slice.join 26943
        GP026P080S05.range410_6
        (Slice.join 26987
        GP026P080S05.range410_7
        GP026P080S05.range410_8))
        (Slice.join 27067
        GP026P080S05.range410_9
        (Slice.join 27103
        GP026P080S06.range410_10
        GP026P080S06.range410_11))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 :=
    (Slice.join 26953
        (Slice.join 26862
        (Slice.join 26806
        (Slice.join 26761
        GP026P080S06.range510_0
        (Slice.join 26786
        GP026P080S06.range510_1
        GP026P080S06.range510_2))
        (Slice.join 26836
        (Slice.join 26822
        GP026P080S06.range510_3
        GP026P080S07.range510_4)
        (Slice.join 26849
        GP026P080S07.range510_5
        GP026P080S07.range510_6)))
        (Slice.join 26901
        (Slice.join 26875
        GP026P080S07.range510_7
        (Slice.join 26888
        GP026P080S07.range510_8
        GP026P080S08.range510_9))
        (Slice.join 26927
        (Slice.join 26914
        GP026P080S08.range510_10
        GP026P080S08.range510_11)
        (Slice.join 26940
        GP026P080S08.range510_12
        GP026P080S08.range510_13))))
        (Slice.join 27044
        (Slice.join 26992
        (Slice.join 26966
        GP026P080S09.range510_14
        (Slice.join 26979
        GP026P080S09.range510_15
        GP026P080S09.range510_16))
        (Slice.join 27018
        (Slice.join 27005
        GP026P080S09.range510_17
        GP026P080S09.range510_18)
        (Slice.join 27031
        GP026P080S10.range510_19
        GP026P080S10.range510_20)))
        (Slice.join 27083
        (Slice.join 27057
        GP026P080S10.range510_21
        (Slice.join 27070
        GP026P080S10.range510_22
        GP026P080S10.range510_23))
        (Slice.join 27109
        (Slice.join 27096
        GP026P080S11.range510_24
        GP026P080S11.range510_25)
        (Slice.join 27122
        GP026P080S11.range510_26
        GP026P080S11.range510_27)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080Done
