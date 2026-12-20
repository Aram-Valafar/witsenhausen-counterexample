import Discharge.ShapeCert.Income.GN022P031S00
import Discharge.ShapeCert.Income.GN022P031S01
import Discharge.ShapeCert.Income.GN022P031S02
import Discharge.ShapeCert.Income.GN022P031S03
import Discharge.ShapeCert.Income.GN022P031S04
import Discharge.ShapeCert.Income.GN022P031S05
import Discharge.ShapeCert.Income.GN022P031S06
import Discharge.ShapeCert.Income.GN022P031S07
import Discharge.ShapeCert.Income.GN022P031S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-22) 31 :=
    GN022P031S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 31 :=
    (Slice.join (-22385)
        (Slice.join (-22593)
        (Slice.join (-22745)
        (Slice.join (-22873)
        GN022P031S00.range300_0
        (Slice.join (-22801)
        GN022P031S00.range300_1
        GN022P031S00.range300_2))
        (Slice.join (-22661)
        (Slice.join (-22701)
        GN022P031S00.range300_3
        GN022P031S00.range300_4)
        (Slice.join (-22625)
        GN022P031S01.range300_5
        GN022P031S01.range300_6)))
        (Slice.join (-22481)
        (Slice.join (-22533)
        (Slice.join (-22561)
        GN022P031S01.range300_7
        GN022P031S01.range300_8)
        (Slice.join (-22505)
        GN022P031S01.range300_9
        GN022P031S02.range300_10))
        (Slice.join (-22433)
        (Slice.join (-22457)
        GN022P031S02.range300_11
        GN022P031S02.range300_12)
        (Slice.join (-22409)
        GN022P031S02.range300_13
        GN022P031S02.range300_14))))
        (Slice.join (-22193)
        (Slice.join (-22289)
        (Slice.join (-22337)
        (Slice.join (-22361)
        GN022P031S03.range300_15
        GN022P031S03.range300_16)
        (Slice.join (-22313)
        GN022P031S03.range300_17
        GN022P031S03.range300_18))
        (Slice.join (-22241)
        (Slice.join (-22265)
        GN022P031S03.range300_19
        GN022P031S04.range300_20)
        (Slice.join (-22217)
        GN022P031S04.range300_21
        GN022P031S04.range300_22)))
        (Slice.join (-22097)
        (Slice.join (-22145)
        (Slice.join (-22169)
        GN022P031S04.range300_23
        GN022P031S04.range300_24)
        (Slice.join (-22121)
        GN022P031S05.range300_25
        GN022P031S05.range300_26))
        (Slice.join (-22049)
        (Slice.join (-22073)
        GN022P031S05.range300_27
        GN022P031S05.range300_28)
        (Slice.join (-22025)
        GN022P031S05.range300_29
        GN022P031S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-22) 31 :=
    (Slice.join (-22377)
        (Slice.join (-22585)
        (Slice.join (-22713)
        GN022P031S06.range400_0
        (Slice.join (-22641)
        GN022P031S06.range400_1
        GN022P031S06.range400_2))
        (Slice.join (-22481)
        (Slice.join (-22533)
        GN022P031S06.range400_3
        GN022P031S06.range400_4)
        (Slice.join (-22429)
        GN022P031S07.range400_5
        GN022P031S07.range400_6)))
        (Slice.join (-22221)
        (Slice.join (-22325)
        GN022P031S07.range400_7
        (Slice.join (-22273)
        GN022P031S07.range400_8
        GN022P031S07.range400_9))
        (Slice.join (-22117)
        (Slice.join (-22169)
        GN022P031S08.range400_10
        GN022P031S08.range400_11)
        (Slice.join (-22065)
        GN022P031S08.range400_12
        GN022P031S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P031Done
