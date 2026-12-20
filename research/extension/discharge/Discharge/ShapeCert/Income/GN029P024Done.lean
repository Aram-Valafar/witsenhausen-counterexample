import Discharge.ShapeCert.Income.GN029P024S00
import Discharge.ShapeCert.Income.GN029P024S01
import Discharge.ShapeCert.Income.GN029P024S02
import Discharge.ShapeCert.Income.GN029P024S03
import Discharge.ShapeCert.Income.GN029P024S04
import Discharge.ShapeCert.Income.GN029P024S05
import Discharge.ShapeCert.Income.GN029P024S06
import Discharge.ShapeCert.Income.GN029P024S07
import Discharge.ShapeCert.Income.GN029P024S08
import Discharge.ShapeCert.Income.GN029P024S09

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN029P024Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-29) 24 :=
    GN029P024S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 24 :=
    (Slice.join (-29553)
        (Slice.join (-29761)
        (Slice.join (-29913)
        (Slice.join (-30041)
        GN029P024S00.range300_0
        (Slice.join (-29969)
        GN029P024S00.range300_1
        GN029P024S00.range300_2))
        (Slice.join (-29829)
        (Slice.join (-29869)
        GN029P024S00.range300_3
        GN029P024S00.range300_4)
        (Slice.join (-29793)
        GN029P024S01.range300_5
        GN029P024S01.range300_6)))
        (Slice.join (-29649)
        (Slice.join (-29701)
        (Slice.join (-29729)
        GN029P024S01.range300_7
        GN029P024S01.range300_8)
        (Slice.join (-29673)
        GN029P024S01.range300_9
        GN029P024S02.range300_10))
        (Slice.join (-29601)
        (Slice.join (-29625)
        GN029P024S02.range300_11
        GN029P024S02.range300_12)
        (Slice.join (-29577)
        GN029P024S02.range300_13
        GN029P024S02.range300_14))))
        (Slice.join (-29361)
        (Slice.join (-29457)
        (Slice.join (-29505)
        (Slice.join (-29529)
        GN029P024S03.range300_15
        GN029P024S03.range300_16)
        (Slice.join (-29481)
        GN029P024S03.range300_17
        GN029P024S03.range300_18))
        (Slice.join (-29409)
        (Slice.join (-29433)
        GN029P024S03.range300_19
        GN029P024S04.range300_20)
        (Slice.join (-29385)
        GN029P024S04.range300_21
        GN029P024S04.range300_22)))
        (Slice.join (-29265)
        (Slice.join (-29313)
        (Slice.join (-29337)
        GN029P024S04.range300_23
        GN029P024S04.range300_24)
        (Slice.join (-29289)
        GN029P024S05.range300_25
        GN029P024S05.range300_26))
        (Slice.join (-29217)
        (Slice.join (-29241)
        GN029P024S05.range300_27
        GN029P024S05.range300_28)
        (Slice.join (-29193)
        GN029P024S05.range300_29
        GN029P024S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-29) 24 :=
    (Slice.join (-29545)
        (Slice.join (-29753)
        (Slice.join (-29881)
        GN029P024S06.range400_0
        (Slice.join (-29809)
        GN029P024S06.range400_1
        GN029P024S06.range400_2))
        (Slice.join (-29649)
        (Slice.join (-29701)
        GN029P024S06.range400_3
        GN029P024S06.range400_4)
        (Slice.join (-29597)
        GN029P024S07.range400_5
        GN029P024S07.range400_6)))
        (Slice.join (-29389)
        (Slice.join (-29493)
        GN029P024S07.range400_7
        (Slice.join (-29441)
        GN029P024S07.range400_8
        GN029P024S07.range400_9))
        (Slice.join (-29285)
        (Slice.join (-29337)
        GN029P024S08.range400_10
        GN029P024S08.range400_11)
        (Slice.join (-29233)
        GN029P024S08.range400_12
        GN029P024S08.range400_13))))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-29) 24 :=
    (Slice.join (-29215)
        GN029P024S08.range500_0
        (Slice.join (-29191)
        GN029P024S08.range500_1
        GN029P024S09.range500_2))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN029P024Done
