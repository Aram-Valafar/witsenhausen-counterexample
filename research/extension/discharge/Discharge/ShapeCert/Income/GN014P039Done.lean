import Discharge.ShapeCert.Income.GN014P039S00
import Discharge.ShapeCert.Income.GN014P039S01
import Discharge.ShapeCert.Income.GN014P039S02
import Discharge.ShapeCert.Income.GN014P039S03
import Discharge.ShapeCert.Income.GN014P039S04
import Discharge.ShapeCert.Income.GN014P039S05
import Discharge.ShapeCert.Income.GN014P039S06
import Discharge.ShapeCert.Income.GN014P039S07

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P039Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-14) 39 :=
    GN014P039S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 39 :=
    (Slice.join (-14193)
        (Slice.join (-14401)
        (Slice.join (-14553)
        (Slice.join (-14681)
        GN014P039S00.range300_0
        (Slice.join (-14609)
        GN014P039S00.range300_1
        GN014P039S00.range300_2))
        (Slice.join (-14469)
        (Slice.join (-14509)
        GN014P039S00.range300_3
        GN014P039S00.range300_4)
        (Slice.join (-14433)
        GN014P039S01.range300_5
        GN014P039S01.range300_6)))
        (Slice.join (-14289)
        (Slice.join (-14341)
        (Slice.join (-14369)
        GN014P039S01.range300_7
        GN014P039S01.range300_8)
        (Slice.join (-14313)
        GN014P039S01.range300_9
        GN014P039S02.range300_10))
        (Slice.join (-14241)
        (Slice.join (-14265)
        GN014P039S02.range300_11
        GN014P039S02.range300_12)
        (Slice.join (-14217)
        GN014P039S02.range300_13
        GN014P039S02.range300_14))))
        (Slice.join (-14001)
        (Slice.join (-14097)
        (Slice.join (-14145)
        (Slice.join (-14169)
        GN014P039S03.range300_15
        GN014P039S03.range300_16)
        (Slice.join (-14121)
        GN014P039S03.range300_17
        GN014P039S03.range300_18))
        (Slice.join (-14049)
        (Slice.join (-14073)
        GN014P039S03.range300_19
        GN014P039S04.range300_20)
        (Slice.join (-14025)
        GN014P039S04.range300_21
        GN014P039S04.range300_22)))
        (Slice.join (-13905)
        (Slice.join (-13953)
        (Slice.join (-13977)
        GN014P039S04.range300_23
        GN014P039S04.range300_24)
        (Slice.join (-13929)
        GN014P039S05.range300_25
        GN014P039S05.range300_26))
        (Slice.join (-13857)
        (Slice.join (-13881)
        GN014P039S05.range300_27
        GN014P039S05.range300_28)
        (Slice.join (-13833)
        GN014P039S05.range300_29
        GN014P039S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 39 :=
    (Slice.join (-14289)
        (Slice.join (-14449)
        (Slice.join (-14521)
        GN014P039S06.range400_0
        GN014P039S06.range400_1)
        (Slice.join (-14393)
        GN014P039S06.range400_2
        (Slice.join (-14341)
        GN014P039S06.range400_3
        GN014P039S06.range400_4)))
        (Slice.join (-14185)
        (Slice.join (-14237)
        GN014P039S07.range400_5
        GN014P039S07.range400_6)
        (Slice.join (-14133)
        GN014P039S07.range400_7
        (Slice.join (-14069)
        GN014P039S07.range400_8
        GN014P039S07.range400_9))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P039Done
