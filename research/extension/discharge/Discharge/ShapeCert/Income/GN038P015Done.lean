import Discharge.ShapeCert.Income.GN038P015S00
import Discharge.ShapeCert.Income.GN038P015S01
import Discharge.ShapeCert.Income.GN038P015S02
import Discharge.ShapeCert.Income.GN038P015S03
import Discharge.ShapeCert.Income.GN038P015S04
import Discharge.ShapeCert.Income.GN038P015S05
import Discharge.ShapeCert.Income.GN038P015S06
import Discharge.ShapeCert.Income.GN038P015S07
import Discharge.ShapeCert.Income.GN038P015S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-38) 15 :=
    GN038P015S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 15 :=
    (Slice.join (-38769)
        (Slice.join (-38977)
        (Slice.join (-39129)
        (Slice.join (-39257)
        GN038P015S00.range300_0
        (Slice.join (-39185)
        GN038P015S00.range300_1
        GN038P015S00.range300_2))
        (Slice.join (-39045)
        (Slice.join (-39085)
        GN038P015S00.range300_3
        GN038P015S00.range300_4)
        (Slice.join (-39009)
        GN038P015S01.range300_5
        GN038P015S01.range300_6)))
        (Slice.join (-38865)
        (Slice.join (-38917)
        (Slice.join (-38945)
        GN038P015S01.range300_7
        GN038P015S01.range300_8)
        (Slice.join (-38889)
        GN038P015S01.range300_9
        GN038P015S02.range300_10))
        (Slice.join (-38817)
        (Slice.join (-38841)
        GN038P015S02.range300_11
        GN038P015S02.range300_12)
        (Slice.join (-38793)
        GN038P015S02.range300_13
        GN038P015S02.range300_14))))
        (Slice.join (-38577)
        (Slice.join (-38673)
        (Slice.join (-38721)
        (Slice.join (-38745)
        GN038P015S03.range300_15
        GN038P015S03.range300_16)
        (Slice.join (-38697)
        GN038P015S03.range300_17
        GN038P015S03.range300_18))
        (Slice.join (-38625)
        (Slice.join (-38649)
        GN038P015S03.range300_19
        GN038P015S04.range300_20)
        (Slice.join (-38601)
        GN038P015S04.range300_21
        GN038P015S04.range300_22)))
        (Slice.join (-38481)
        (Slice.join (-38529)
        (Slice.join (-38553)
        GN038P015S04.range300_23
        GN038P015S04.range300_24)
        (Slice.join (-38505)
        GN038P015S05.range300_25
        GN038P015S05.range300_26))
        (Slice.join (-38433)
        (Slice.join (-38457)
        GN038P015S05.range300_27
        GN038P015S05.range300_28)
        (Slice.join (-38409)
        GN038P015S05.range300_29
        GN038P015S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-38) 15 :=
    (Slice.join (-38761)
        (Slice.join (-38969)
        (Slice.join (-39097)
        GN038P015S06.range400_0
        (Slice.join (-39025)
        GN038P015S06.range400_1
        GN038P015S06.range400_2))
        (Slice.join (-38865)
        (Slice.join (-38917)
        GN038P015S06.range400_3
        GN038P015S06.range400_4)
        (Slice.join (-38813)
        GN038P015S07.range400_5
        GN038P015S07.range400_6)))
        (Slice.join (-38605)
        (Slice.join (-38709)
        GN038P015S07.range400_7
        (Slice.join (-38657)
        GN038P015S07.range400_8
        GN038P015S07.range400_9))
        (Slice.join (-38501)
        (Slice.join (-38553)
        GN038P015S08.range400_10
        GN038P015S08.range400_11)
        (Slice.join (-38449)
        GN038P015S08.range400_12
        GN038P015S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P015Done
