import Discharge.ShapeCert.Income.GN037P015S00
import Discharge.ShapeCert.Income.GN037P015S01
import Discharge.ShapeCert.Income.GN037P015S02
import Discharge.ShapeCert.Income.GN037P015S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P015Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-37) 15 :=
    GN037P015S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 15 :=
    (Slice.join (-38225)
        (Slice.join (-38321)
        (Slice.join (-38377)
        GN037P015S00.range300_0
        (Slice.join (-38349)
        GN037P015S00.range300_1
        GN037P015S00.range300_2))
        (Slice.join (-38293)
        GN037P015S00.range300_3
        (Slice.join (-38261)
        GN037P015S00.range300_4
        GN037P015S01.range300_5)))
        (Slice.join (-38097)
        (Slice.join (-38189)
        GN037P015S01.range300_6
        (Slice.join (-38145)
        GN037P015S01.range300_7
        GN037P015S01.range300_8))
        (Slice.join (-38037)
        GN037P015S01.range300_9
        (Slice.join (-37949)
        GN037P015S02.range300_10
        GN037P015S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-37) 15 :=
    (Slice.join (-38245)
        (Slice.join (-38349)
        GN037P015S02.range400_0
        (Slice.join (-38297)
        GN037P015S02.range400_1
        GN037P015S02.range400_2))
        (Slice.join (-38185)
        GN037P015S02.range400_3
        (Slice.join (-38097)
        GN037P015S03.range400_4
        GN037P015S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P015Done
