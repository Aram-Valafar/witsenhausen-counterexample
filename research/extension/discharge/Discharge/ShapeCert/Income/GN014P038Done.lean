import Discharge.ShapeCert.Income.GN014P038S00
import Discharge.ShapeCert.Income.GN014P038S01
import Discharge.ShapeCert.Income.GN014P038S02
import Discharge.ShapeCert.Income.GN014P038S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P038Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-14) 38 :=
    GN014P038S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-14) 38 :=
    (Slice.join (-14673)
        (Slice.join (-14769)
        (Slice.join (-14825)
        GN014P038S00.range300_0
        (Slice.join (-14797)
        GN014P038S00.range300_1
        GN014P038S00.range300_2))
        (Slice.join (-14741)
        GN014P038S00.range300_3
        (Slice.join (-14709)
        GN014P038S00.range300_4
        GN014P038S01.range300_5)))
        (Slice.join (-14545)
        (Slice.join (-14637)
        GN014P038S01.range300_6
        (Slice.join (-14593)
        GN014P038S01.range300_7
        GN014P038S01.range300_8))
        (Slice.join (-14485)
        GN014P038S01.range300_9
        (Slice.join (-14397)
        GN014P038S02.range300_10
        GN014P038S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-14) 38 :=
    (Slice.join (-14693)
        (Slice.join (-14797)
        GN014P038S02.range400_0
        (Slice.join (-14745)
        GN014P038S02.range400_1
        GN014P038S02.range400_2))
        (Slice.join (-14633)
        GN014P038S02.range400_3
        (Slice.join (-14545)
        GN014P038S03.range400_4
        GN014P038S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN014P038Done
