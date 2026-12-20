import Discharge.ShapeCert.Income.GN030P023S00
import Discharge.ShapeCert.Income.GN030P023S01
import Discharge.ShapeCert.Income.GN030P023S02
import Discharge.ShapeCert.Income.GN030P023S03
import Discharge.ShapeCert.Income.GN030P023S04
import Discharge.ShapeCert.Income.GN030P023S05
import Discharge.ShapeCert.Income.GN030P023S06
import Discharge.ShapeCert.Income.GN030P023S07
import Discharge.ShapeCert.Income.GN030P023S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P023Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-30) 23 :=
    GN030P023S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-30) 23 :=
    (Slice.join (-30577)
        (Slice.join (-30785)
        (Slice.join (-30937)
        (Slice.join (-31065)
        GN030P023S00.range300_0
        (Slice.join (-30993)
        GN030P023S00.range300_1
        GN030P023S00.range300_2))
        (Slice.join (-30853)
        (Slice.join (-30893)
        GN030P023S00.range300_3
        GN030P023S00.range300_4)
        (Slice.join (-30817)
        GN030P023S01.range300_5
        GN030P023S01.range300_6)))
        (Slice.join (-30673)
        (Slice.join (-30725)
        (Slice.join (-30753)
        GN030P023S01.range300_7
        GN030P023S01.range300_8)
        (Slice.join (-30697)
        GN030P023S01.range300_9
        GN030P023S02.range300_10))
        (Slice.join (-30625)
        (Slice.join (-30649)
        GN030P023S02.range300_11
        GN030P023S02.range300_12)
        (Slice.join (-30601)
        GN030P023S02.range300_13
        GN030P023S02.range300_14))))
        (Slice.join (-30385)
        (Slice.join (-30481)
        (Slice.join (-30529)
        (Slice.join (-30553)
        GN030P023S03.range300_15
        GN030P023S03.range300_16)
        (Slice.join (-30505)
        GN030P023S03.range300_17
        GN030P023S03.range300_18))
        (Slice.join (-30433)
        (Slice.join (-30457)
        GN030P023S03.range300_19
        GN030P023S04.range300_20)
        (Slice.join (-30409)
        GN030P023S04.range300_21
        GN030P023S04.range300_22)))
        (Slice.join (-30289)
        (Slice.join (-30337)
        (Slice.join (-30361)
        GN030P023S04.range300_23
        GN030P023S04.range300_24)
        (Slice.join (-30313)
        GN030P023S05.range300_25
        GN030P023S05.range300_26))
        (Slice.join (-30241)
        (Slice.join (-30265)
        GN030P023S05.range300_27
        GN030P023S05.range300_28)
        (Slice.join (-30217)
        GN030P023S05.range300_29
        GN030P023S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 23 :=
    (Slice.join (-30569)
        (Slice.join (-30777)
        (Slice.join (-30905)
        GN030P023S06.range400_0
        (Slice.join (-30833)
        GN030P023S06.range400_1
        GN030P023S06.range400_2))
        (Slice.join (-30673)
        (Slice.join (-30725)
        GN030P023S06.range400_3
        GN030P023S06.range400_4)
        (Slice.join (-30621)
        GN030P023S07.range400_5
        GN030P023S07.range400_6)))
        (Slice.join (-30413)
        (Slice.join (-30517)
        GN030P023S07.range400_7
        (Slice.join (-30465)
        GN030P023S07.range400_8
        GN030P023S07.range400_9))
        (Slice.join (-30309)
        (Slice.join (-30361)
        GN030P023S08.range400_10
        GN030P023S08.range400_11)
        (Slice.join (-30257)
        GN030P023S08.range400_12
        GN030P023S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P023Done
