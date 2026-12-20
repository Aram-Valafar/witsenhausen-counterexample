import Discharge.ShapeCert.Income.GN023P030S00
import Discharge.ShapeCert.Income.GN023P030S01
import Discharge.ShapeCert.Income.GN023P030S02
import Discharge.ShapeCert.Income.GN023P030S03
import Discharge.ShapeCert.Income.GN023P030S04
import Discharge.ShapeCert.Income.GN023P030S05
import Discharge.ShapeCert.Income.GN023P030S06
import Discharge.ShapeCert.Income.GN023P030S07
import Discharge.ShapeCert.Income.GN023P030S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN023P030Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-23) 30 :=
    GN023P030S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-23) 30 :=
    (Slice.join (-23409)
        (Slice.join (-23617)
        (Slice.join (-23769)
        (Slice.join (-23897)
        GN023P030S00.range300_0
        (Slice.join (-23825)
        GN023P030S00.range300_1
        GN023P030S00.range300_2))
        (Slice.join (-23685)
        (Slice.join (-23725)
        GN023P030S00.range300_3
        GN023P030S00.range300_4)
        (Slice.join (-23649)
        GN023P030S01.range300_5
        GN023P030S01.range300_6)))
        (Slice.join (-23505)
        (Slice.join (-23557)
        (Slice.join (-23585)
        GN023P030S01.range300_7
        GN023P030S01.range300_8)
        (Slice.join (-23529)
        GN023P030S01.range300_9
        GN023P030S02.range300_10))
        (Slice.join (-23457)
        (Slice.join (-23481)
        GN023P030S02.range300_11
        GN023P030S02.range300_12)
        (Slice.join (-23433)
        GN023P030S02.range300_13
        GN023P030S02.range300_14))))
        (Slice.join (-23217)
        (Slice.join (-23313)
        (Slice.join (-23361)
        (Slice.join (-23385)
        GN023P030S03.range300_15
        GN023P030S03.range300_16)
        (Slice.join (-23337)
        GN023P030S03.range300_17
        GN023P030S03.range300_18))
        (Slice.join (-23265)
        (Slice.join (-23289)
        GN023P030S03.range300_19
        GN023P030S04.range300_20)
        (Slice.join (-23241)
        GN023P030S04.range300_21
        GN023P030S04.range300_22)))
        (Slice.join (-23121)
        (Slice.join (-23169)
        (Slice.join (-23193)
        GN023P030S04.range300_23
        GN023P030S04.range300_24)
        (Slice.join (-23145)
        GN023P030S05.range300_25
        GN023P030S05.range300_26))
        (Slice.join (-23073)
        (Slice.join (-23097)
        GN023P030S05.range300_27
        GN023P030S05.range300_28)
        (Slice.join (-23049)
        GN023P030S05.range300_29
        GN023P030S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 30 :=
    (Slice.join (-23401)
        (Slice.join (-23609)
        (Slice.join (-23737)
        GN023P030S06.range400_0
        (Slice.join (-23665)
        GN023P030S06.range400_1
        GN023P030S06.range400_2))
        (Slice.join (-23505)
        (Slice.join (-23557)
        GN023P030S06.range400_3
        GN023P030S06.range400_4)
        (Slice.join (-23453)
        GN023P030S07.range400_5
        GN023P030S07.range400_6)))
        (Slice.join (-23245)
        (Slice.join (-23349)
        GN023P030S07.range400_7
        (Slice.join (-23297)
        GN023P030S07.range400_8
        GN023P030S07.range400_9))
        (Slice.join (-23141)
        (Slice.join (-23193)
        GN023P030S08.range400_10
        GN023P030S08.range400_11)
        (Slice.join (-23089)
        GN023P030S08.range400_12
        GN023P030S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN023P030Done
