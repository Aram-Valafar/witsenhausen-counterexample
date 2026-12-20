import Discharge.ShapeCert.Income.GN020P033S00
import Discharge.ShapeCert.Income.GN020P033S01
import Discharge.ShapeCert.Income.GN020P033S02
import Discharge.ShapeCert.Income.GN020P033S03
import Discharge.ShapeCert.Income.GN020P033S04
import Discharge.ShapeCert.Income.GN020P033S05
import Discharge.ShapeCert.Income.GN020P033S06
import Discharge.ShapeCert.Income.GN020P033S07
import Discharge.ShapeCert.Income.GN020P033S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P033Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-20) 33 :=
    GN020P033S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-20) 33 :=
    (Slice.join (-20337)
        (Slice.join (-20545)
        (Slice.join (-20697)
        (Slice.join (-20825)
        GN020P033S00.range300_0
        (Slice.join (-20753)
        GN020P033S00.range300_1
        GN020P033S00.range300_2))
        (Slice.join (-20613)
        (Slice.join (-20653)
        GN020P033S00.range300_3
        GN020P033S00.range300_4)
        (Slice.join (-20577)
        GN020P033S01.range300_5
        GN020P033S01.range300_6)))
        (Slice.join (-20433)
        (Slice.join (-20485)
        (Slice.join (-20513)
        GN020P033S01.range300_7
        GN020P033S01.range300_8)
        (Slice.join (-20457)
        GN020P033S01.range300_9
        GN020P033S02.range300_10))
        (Slice.join (-20385)
        (Slice.join (-20409)
        GN020P033S02.range300_11
        GN020P033S02.range300_12)
        (Slice.join (-20361)
        GN020P033S02.range300_13
        GN020P033S02.range300_14))))
        (Slice.join (-20145)
        (Slice.join (-20241)
        (Slice.join (-20289)
        (Slice.join (-20313)
        GN020P033S03.range300_15
        GN020P033S03.range300_16)
        (Slice.join (-20265)
        GN020P033S03.range300_17
        GN020P033S03.range300_18))
        (Slice.join (-20193)
        (Slice.join (-20217)
        GN020P033S03.range300_19
        GN020P033S04.range300_20)
        (Slice.join (-20169)
        GN020P033S04.range300_21
        GN020P033S04.range300_22)))
        (Slice.join (-20049)
        (Slice.join (-20097)
        (Slice.join (-20121)
        GN020P033S04.range300_23
        GN020P033S04.range300_24)
        (Slice.join (-20073)
        GN020P033S05.range300_25
        GN020P033S05.range300_26))
        (Slice.join (-20001)
        (Slice.join (-20025)
        GN020P033S05.range300_27
        GN020P033S05.range300_28)
        (Slice.join (-19977)
        GN020P033S05.range300_29
        GN020P033S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 33 :=
    (Slice.join (-20329)
        (Slice.join (-20537)
        (Slice.join (-20665)
        GN020P033S06.range400_0
        (Slice.join (-20593)
        GN020P033S06.range400_1
        GN020P033S06.range400_2))
        (Slice.join (-20433)
        (Slice.join (-20485)
        GN020P033S06.range400_3
        GN020P033S06.range400_4)
        (Slice.join (-20381)
        GN020P033S07.range400_5
        GN020P033S07.range400_6)))
        (Slice.join (-20173)
        (Slice.join (-20277)
        GN020P033S07.range400_7
        (Slice.join (-20225)
        GN020P033S07.range400_8
        GN020P033S07.range400_9))
        (Slice.join (-20069)
        (Slice.join (-20121)
        GN020P033S08.range400_10
        GN020P033S08.range400_11)
        (Slice.join (-20017)
        GN020P033S08.range400_12
        GN020P033S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P033Done
