import Discharge.ShapeCert.Income.GP028P082S00
import Discharge.ShapeCert.Income.GP028P082S01
import Discharge.ShapeCert.Income.GP028P082S02
import Discharge.ShapeCert.Income.GP028P082S03
import Discharge.ShapeCert.Income.GP028P082S04
import Discharge.ShapeCert.Income.GP028P082S05
import Discharge.ShapeCert.Income.GP028P082S06
import Discharge.ShapeCert.Income.GP028P082S07
import Discharge.ShapeCert.Income.GP028P082S08
import Discharge.ShapeCert.Income.GP028P082S09
import Discharge.ShapeCert.Income.GP028P082S10
import Discharge.ShapeCert.Income.GP028P082S11

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 28 82 :=
    GP028P082S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 28 82 :=
    (Slice.join 28859
        (Slice.join 28635
        (Slice.join 28439
        (Slice.join 28339
        GP028P082S00.range310_0
        GP028P082S00.range310_1)
        (Slice.join 28515
        GP028P082S00.range310_2
        (Slice.join 28579
        GP028P082S00.range310_3
        GP028P082S00.range310_4)))
        (Slice.join 28735
        (Slice.join 28687
        GP028P082S01.range310_5
        GP028P082S01.range310_6)
        (Slice.join 28779
        GP028P082S01.range310_7
        (Slice.join 28819
        GP028P082S01.range310_8
        GP028P082S01.range310_9))))
        (Slice.join 29027
        (Slice.join 28931
        (Slice.join 28895
        GP028P082S02.range310_10
        GP028P082S02.range310_11)
        (Slice.join 28963
        GP028P082S02.range310_12
        (Slice.join 28995
        GP028P082S02.range310_13
        GP028P082S02.range310_14)))
        (Slice.join 29115
        (Slice.join 29059
        GP028P082S03.range310_15
        (Slice.join 29087
        GP028P082S03.range310_16
        GP028P082S03.range310_17))
        (Slice.join 29143
        GP028P082S03.range310_18
        (Slice.join 29171
        GP028P082S03.range310_19
        GP028P082S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 28 82 :=
    (Slice.join 28943
        (Slice.join 28771
        (Slice.join 28591
        GP028P082S04.range410_0
        (Slice.join 28691
        GP028P082S04.range410_1
        GP028P082S04.range410_2))
        (Slice.join 28835
        GP028P082S04.range410_3
        (Slice.join 28891
        GP028P082S04.range410_4
        GP028P082S05.range410_5)))
        (Slice.join 29075
        (Slice.join 28991
        GP028P082S05.range410_6
        (Slice.join 29035
        GP028P082S05.range410_7
        GP028P082S05.range410_8))
        (Slice.join 29115
        GP028P082S05.range410_9
        (Slice.join 29151
        GP028P082S06.range410_10
        GP028P082S06.range410_11))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 82 :=
    (Slice.join 29001
        (Slice.join 28910
        (Slice.join 28854
        (Slice.join 28809
        GP028P082S06.range510_0
        (Slice.join 28834
        GP028P082S06.range510_1
        GP028P082S06.range510_2))
        (Slice.join 28884
        (Slice.join 28870
        GP028P082S06.range510_3
        GP028P082S07.range510_4)
        (Slice.join 28897
        GP028P082S07.range510_5
        GP028P082S07.range510_6)))
        (Slice.join 28949
        (Slice.join 28923
        GP028P082S07.range510_7
        (Slice.join 28936
        GP028P082S07.range510_8
        GP028P082S08.range510_9))
        (Slice.join 28975
        (Slice.join 28962
        GP028P082S08.range510_10
        GP028P082S08.range510_11)
        (Slice.join 28988
        GP028P082S08.range510_12
        GP028P082S08.range510_13))))
        (Slice.join 29092
        (Slice.join 29040
        (Slice.join 29014
        GP028P082S09.range510_14
        (Slice.join 29027
        GP028P082S09.range510_15
        GP028P082S09.range510_16))
        (Slice.join 29066
        (Slice.join 29053
        GP028P082S09.range510_17
        GP028P082S09.range510_18)
        (Slice.join 29079
        GP028P082S10.range510_19
        GP028P082S10.range510_20)))
        (Slice.join 29131
        (Slice.join 29105
        GP028P082S10.range510_21
        (Slice.join 29118
        GP028P082S10.range510_22
        GP028P082S10.range510_23))
        (Slice.join 29157
        (Slice.join 29144
        GP028P082S11.range510_24
        GP028P082S11.range510_25)
        (Slice.join 29170
        GP028P082S11.range510_26
        GP028P082S11.range510_27)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P082Done
