import Discharge.ShapeCert.Income.GN015P038S00
import Discharge.ShapeCert.Income.GN015P038S01
import Discharge.ShapeCert.Income.GN015P038S02
import Discharge.ShapeCert.Income.GN015P038S03
import Discharge.ShapeCert.Income.GN015P038S04
import Discharge.ShapeCert.Income.GN015P038S05
import Discharge.ShapeCert.Income.GN015P038S06
import Discharge.ShapeCert.Income.GN015P038S07
import Discharge.ShapeCert.Income.GN015P038S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN015P038Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-15) 38 :=
    GN015P038S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-15) 38 :=
    (Slice.join (-15217)
        (Slice.join (-15425)
        (Slice.join (-15577)
        (Slice.join (-15705)
        GN015P038S00.range300_0
        (Slice.join (-15633)
        GN015P038S00.range300_1
        GN015P038S00.range300_2))
        (Slice.join (-15493)
        (Slice.join (-15533)
        GN015P038S00.range300_3
        GN015P038S00.range300_4)
        (Slice.join (-15457)
        GN015P038S01.range300_5
        GN015P038S01.range300_6)))
        (Slice.join (-15313)
        (Slice.join (-15365)
        (Slice.join (-15393)
        GN015P038S01.range300_7
        GN015P038S01.range300_8)
        (Slice.join (-15337)
        GN015P038S01.range300_9
        GN015P038S02.range300_10))
        (Slice.join (-15265)
        (Slice.join (-15289)
        GN015P038S02.range300_11
        GN015P038S02.range300_12)
        (Slice.join (-15241)
        GN015P038S02.range300_13
        GN015P038S02.range300_14))))
        (Slice.join (-15025)
        (Slice.join (-15121)
        (Slice.join (-15169)
        (Slice.join (-15193)
        GN015P038S03.range300_15
        GN015P038S03.range300_16)
        (Slice.join (-15145)
        GN015P038S03.range300_17
        GN015P038S03.range300_18))
        (Slice.join (-15073)
        (Slice.join (-15097)
        GN015P038S03.range300_19
        GN015P038S04.range300_20)
        (Slice.join (-15049)
        GN015P038S04.range300_21
        GN015P038S04.range300_22)))
        (Slice.join (-14929)
        (Slice.join (-14977)
        (Slice.join (-15001)
        GN015P038S04.range300_23
        GN015P038S04.range300_24)
        (Slice.join (-14953)
        GN015P038S05.range300_25
        GN015P038S05.range300_26))
        (Slice.join (-14881)
        (Slice.join (-14905)
        GN015P038S05.range300_27
        GN015P038S05.range300_28)
        (Slice.join (-14857)
        GN015P038S05.range300_29
        GN015P038S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-15) 38 :=
    (Slice.join (-15209)
        (Slice.join (-15417)
        (Slice.join (-15545)
        GN015P038S06.range400_0
        (Slice.join (-15473)
        GN015P038S06.range400_1
        GN015P038S06.range400_2))
        (Slice.join (-15313)
        (Slice.join (-15365)
        GN015P038S06.range400_3
        GN015P038S06.range400_4)
        (Slice.join (-15261)
        GN015P038S07.range400_5
        GN015P038S07.range400_6)))
        (Slice.join (-15053)
        (Slice.join (-15157)
        GN015P038S07.range400_7
        (Slice.join (-15105)
        GN015P038S07.range400_8
        GN015P038S07.range400_9))
        (Slice.join (-14949)
        (Slice.join (-15001)
        GN015P038S08.range400_10
        GN015P038S08.range400_11)
        (Slice.join (-14897)
        GN015P038S08.range400_12
        GN015P038S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN015P038Done
