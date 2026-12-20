import Discharge.ShapeCert.Income.GN033P019S00
import Discharge.ShapeCert.Income.GN033P019S01
import Discharge.ShapeCert.Income.GN033P019S02
import Discharge.ShapeCert.Income.GN033P019S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P019Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-33) 19 :=
    GN033P019S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 19 :=
    (Slice.join (-34129)
        (Slice.join (-34225)
        (Slice.join (-34281)
        GN033P019S00.range300_0
        (Slice.join (-34253)
        GN033P019S00.range300_1
        GN033P019S00.range300_2))
        (Slice.join (-34197)
        GN033P019S00.range300_3
        (Slice.join (-34165)
        GN033P019S00.range300_4
        GN033P019S01.range300_5)))
        (Slice.join (-34001)
        (Slice.join (-34093)
        GN033P019S01.range300_6
        (Slice.join (-34049)
        GN033P019S01.range300_7
        GN033P019S01.range300_8))
        (Slice.join (-33941)
        GN033P019S01.range300_9
        (Slice.join (-33853)
        GN033P019S02.range300_10
        GN033P019S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-33) 19 :=
    (Slice.join (-34149)
        (Slice.join (-34253)
        GN033P019S02.range400_0
        (Slice.join (-34201)
        GN033P019S02.range400_1
        GN033P019S02.range400_2))
        (Slice.join (-34089)
        GN033P019S02.range400_3
        (Slice.join (-34001)
        GN033P019S03.range400_4
        GN033P019S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P019Done
