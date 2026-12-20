import Discharge.ShapeCert.Income.GN016P037S00
import Discharge.ShapeCert.Income.GN016P037S01
import Discharge.ShapeCert.Income.GN016P037S02
import Discharge.ShapeCert.Income.GN016P037S03
import Discharge.ShapeCert.Income.GN016P037S04
import Discharge.ShapeCert.Income.GN016P037S05
import Discharge.ShapeCert.Income.GN016P037S06
import Discharge.ShapeCert.Income.GN016P037S07
import Discharge.ShapeCert.Income.GN016P037S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN016P037Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-16) 37 :=
    GN016P037S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 37 :=
    (Slice.join (-16241)
        (Slice.join (-16449)
        (Slice.join (-16601)
        (Slice.join (-16729)
        GN016P037S00.range300_0
        (Slice.join (-16657)
        GN016P037S00.range300_1
        GN016P037S00.range300_2))
        (Slice.join (-16517)
        (Slice.join (-16557)
        GN016P037S00.range300_3
        GN016P037S00.range300_4)
        (Slice.join (-16481)
        GN016P037S01.range300_5
        GN016P037S01.range300_6)))
        (Slice.join (-16337)
        (Slice.join (-16389)
        (Slice.join (-16417)
        GN016P037S01.range300_7
        GN016P037S01.range300_8)
        (Slice.join (-16361)
        GN016P037S01.range300_9
        GN016P037S02.range300_10))
        (Slice.join (-16289)
        (Slice.join (-16313)
        GN016P037S02.range300_11
        GN016P037S02.range300_12)
        (Slice.join (-16265)
        GN016P037S02.range300_13
        GN016P037S02.range300_14))))
        (Slice.join (-16049)
        (Slice.join (-16145)
        (Slice.join (-16193)
        (Slice.join (-16217)
        GN016P037S03.range300_15
        GN016P037S03.range300_16)
        (Slice.join (-16169)
        GN016P037S03.range300_17
        GN016P037S03.range300_18))
        (Slice.join (-16097)
        (Slice.join (-16121)
        GN016P037S03.range300_19
        GN016P037S04.range300_20)
        (Slice.join (-16073)
        GN016P037S04.range300_21
        GN016P037S04.range300_22)))
        (Slice.join (-15953)
        (Slice.join (-16001)
        (Slice.join (-16025)
        GN016P037S04.range300_23
        GN016P037S04.range300_24)
        (Slice.join (-15977)
        GN016P037S05.range300_25
        GN016P037S05.range300_26))
        (Slice.join (-15905)
        (Slice.join (-15929)
        GN016P037S05.range300_27
        GN016P037S05.range300_28)
        (Slice.join (-15881)
        GN016P037S05.range300_29
        GN016P037S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-16) 37 :=
    (Slice.join (-16233)
        (Slice.join (-16441)
        (Slice.join (-16569)
        GN016P037S06.range400_0
        (Slice.join (-16497)
        GN016P037S06.range400_1
        GN016P037S06.range400_2))
        (Slice.join (-16337)
        (Slice.join (-16389)
        GN016P037S06.range400_3
        GN016P037S06.range400_4)
        (Slice.join (-16285)
        GN016P037S07.range400_5
        GN016P037S07.range400_6)))
        (Slice.join (-16077)
        (Slice.join (-16181)
        GN016P037S07.range400_7
        (Slice.join (-16129)
        GN016P037S07.range400_8
        GN016P037S07.range400_9))
        (Slice.join (-15973)
        (Slice.join (-16025)
        GN016P037S08.range400_10
        GN016P037S08.range400_11)
        (Slice.join (-15921)
        GN016P037S08.range400_12
        GN016P037S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN016P037Done
