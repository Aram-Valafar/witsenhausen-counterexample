import Discharge.ShapeCert.Income.GN033P020S00
import Discharge.ShapeCert.Income.GN033P020S01
import Discharge.ShapeCert.Income.GN033P020S02
import Discharge.ShapeCert.Income.GN033P020S03
import Discharge.ShapeCert.Income.GN033P020S04
import Discharge.ShapeCert.Income.GN033P020S05
import Discharge.ShapeCert.Income.GN033P020S06
import Discharge.ShapeCert.Income.GN033P020S07
import Discharge.ShapeCert.Income.GN033P020S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-33) 20 :=
    GN033P020S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 :=
    (Slice.join (-33649)
        (Slice.join (-33857)
        (Slice.join (-34009)
        (Slice.join (-34137)
        GN033P020S00.range300_0
        (Slice.join (-34065)
        GN033P020S00.range300_1
        GN033P020S00.range300_2))
        (Slice.join (-33925)
        (Slice.join (-33965)
        GN033P020S00.range300_3
        GN033P020S00.range300_4)
        (Slice.join (-33889)
        GN033P020S01.range300_5
        GN033P020S01.range300_6)))
        (Slice.join (-33745)
        (Slice.join (-33797)
        (Slice.join (-33825)
        GN033P020S01.range300_7
        GN033P020S01.range300_8)
        (Slice.join (-33769)
        GN033P020S01.range300_9
        GN033P020S02.range300_10))
        (Slice.join (-33697)
        (Slice.join (-33721)
        GN033P020S02.range300_11
        GN033P020S02.range300_12)
        (Slice.join (-33673)
        GN033P020S02.range300_13
        GN033P020S02.range300_14))))
        (Slice.join (-33457)
        (Slice.join (-33553)
        (Slice.join (-33601)
        (Slice.join (-33625)
        GN033P020S03.range300_15
        GN033P020S03.range300_16)
        (Slice.join (-33577)
        GN033P020S03.range300_17
        GN033P020S03.range300_18))
        (Slice.join (-33505)
        (Slice.join (-33529)
        GN033P020S03.range300_19
        GN033P020S04.range300_20)
        (Slice.join (-33481)
        GN033P020S04.range300_21
        GN033P020S04.range300_22)))
        (Slice.join (-33361)
        (Slice.join (-33409)
        (Slice.join (-33433)
        GN033P020S04.range300_23
        GN033P020S04.range300_24)
        (Slice.join (-33385)
        GN033P020S05.range300_25
        GN033P020S05.range300_26))
        (Slice.join (-33313)
        (Slice.join (-33337)
        GN033P020S05.range300_27
        GN033P020S05.range300_28)
        (Slice.join (-33289)
        GN033P020S05.range300_29
        GN033P020S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-33) 20 :=
    (Slice.join (-33641)
        (Slice.join (-33849)
        (Slice.join (-33977)
        GN033P020S06.range400_0
        (Slice.join (-33905)
        GN033P020S06.range400_1
        GN033P020S06.range400_2))
        (Slice.join (-33745)
        (Slice.join (-33797)
        GN033P020S06.range400_3
        GN033P020S06.range400_4)
        (Slice.join (-33693)
        GN033P020S07.range400_5
        GN033P020S07.range400_6)))
        (Slice.join (-33485)
        (Slice.join (-33589)
        GN033P020S07.range400_7
        (Slice.join (-33537)
        GN033P020S07.range400_8
        GN033P020S07.range400_9))
        (Slice.join (-33381)
        (Slice.join (-33433)
        GN033P020S08.range400_10
        GN033P020S08.range400_11)
        (Slice.join (-33329)
        GN033P020S08.range400_12
        GN033P020S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020Done
