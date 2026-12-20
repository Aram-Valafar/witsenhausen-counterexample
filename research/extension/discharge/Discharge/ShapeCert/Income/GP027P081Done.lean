import Discharge.ShapeCert.Income.GP027P081S00
import Discharge.ShapeCert.Income.GP027P081S01
import Discharge.ShapeCert.Income.GP027P081S02
import Discharge.ShapeCert.Income.GP027P081S03
import Discharge.ShapeCert.Income.GP027P081S04
import Discharge.ShapeCert.Income.GP027P081S05
import Discharge.ShapeCert.Income.GP027P081S06
import Discharge.ShapeCert.Income.GP027P081S07
import Discharge.ShapeCert.Income.GP027P081S08
import Discharge.ShapeCert.Income.GP027P081S09
import Discharge.ShapeCert.Income.GP027P081S10
import Discharge.ShapeCert.Income.GP027P081S11

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 27 81 :=
    GP027P081S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 81 :=
    (Slice.join 27835
        (Slice.join 27611
        (Slice.join 27415
        (Slice.join 27315
        GP027P081S00.range310_0
        GP027P081S00.range310_1)
        (Slice.join 27491
        GP027P081S00.range310_2
        (Slice.join 27555
        GP027P081S00.range310_3
        GP027P081S00.range310_4)))
        (Slice.join 27711
        (Slice.join 27663
        GP027P081S01.range310_5
        GP027P081S01.range310_6)
        (Slice.join 27755
        GP027P081S01.range310_7
        (Slice.join 27795
        GP027P081S01.range310_8
        GP027P081S01.range310_9))))
        (Slice.join 28003
        (Slice.join 27907
        (Slice.join 27871
        GP027P081S02.range310_10
        GP027P081S02.range310_11)
        (Slice.join 27939
        GP027P081S02.range310_12
        (Slice.join 27971
        GP027P081S02.range310_13
        GP027P081S02.range310_14)))
        (Slice.join 28091
        (Slice.join 28035
        GP027P081S03.range310_15
        (Slice.join 28063
        GP027P081S03.range310_16
        GP027P081S03.range310_17))
        (Slice.join 28119
        GP027P081S03.range310_18
        (Slice.join 28147
        GP027P081S03.range310_19
        GP027P081S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 27 81 :=
    (Slice.join 27919
        (Slice.join 27747
        (Slice.join 27567
        GP027P081S04.range410_0
        (Slice.join 27667
        GP027P081S04.range410_1
        GP027P081S04.range410_2))
        (Slice.join 27811
        GP027P081S04.range410_3
        (Slice.join 27867
        GP027P081S04.range410_4
        GP027P081S05.range410_5)))
        (Slice.join 28051
        (Slice.join 27967
        GP027P081S05.range410_6
        (Slice.join 28011
        GP027P081S05.range410_7
        GP027P081S05.range410_8))
        (Slice.join 28091
        GP027P081S05.range410_9
        (Slice.join 28127
        GP027P081S06.range410_10
        GP027P081S06.range410_11))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 :=
    (Slice.join 27977
        (Slice.join 27886
        (Slice.join 27830
        (Slice.join 27785
        GP027P081S06.range510_0
        (Slice.join 27810
        GP027P081S06.range510_1
        GP027P081S06.range510_2))
        (Slice.join 27860
        (Slice.join 27846
        GP027P081S06.range510_3
        GP027P081S07.range510_4)
        (Slice.join 27873
        GP027P081S07.range510_5
        GP027P081S07.range510_6)))
        (Slice.join 27925
        (Slice.join 27899
        GP027P081S07.range510_7
        (Slice.join 27912
        GP027P081S07.range510_8
        GP027P081S08.range510_9))
        (Slice.join 27951
        (Slice.join 27938
        GP027P081S08.range510_10
        GP027P081S08.range510_11)
        (Slice.join 27964
        GP027P081S08.range510_12
        GP027P081S08.range510_13))))
        (Slice.join 28068
        (Slice.join 28016
        (Slice.join 27990
        GP027P081S09.range510_14
        (Slice.join 28003
        GP027P081S09.range510_15
        GP027P081S09.range510_16))
        (Slice.join 28042
        (Slice.join 28029
        GP027P081S09.range510_17
        GP027P081S09.range510_18)
        (Slice.join 28055
        GP027P081S10.range510_19
        GP027P081S10.range510_20)))
        (Slice.join 28107
        (Slice.join 28081
        GP027P081S10.range510_21
        (Slice.join 28094
        GP027P081S10.range510_22
        GP027P081S10.range510_23))
        (Slice.join 28133
        (Slice.join 28120
        GP027P081S11.range510_24
        GP027P081S11.range510_25)
        (Slice.join 28146
        GP027P081S11.range510_26
        GP027P081S11.range510_27)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081Done
