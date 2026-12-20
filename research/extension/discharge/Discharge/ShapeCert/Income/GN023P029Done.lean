import Discharge.ShapeCert.Income.GN023P029S00
import Discharge.ShapeCert.Income.GN023P029S01
import Discharge.ShapeCert.Income.GN023P029S02
import Discharge.ShapeCert.Income.GN023P029S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN023P029Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-23) 29 :=
    GN023P029S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-23) 29 :=
    (Slice.join (-23889)
        (Slice.join (-23985)
        (Slice.join (-24041)
        GN023P029S00.range300_0
        (Slice.join (-24013)
        GN023P029S00.range300_1
        GN023P029S00.range300_2))
        (Slice.join (-23957)
        GN023P029S00.range300_3
        (Slice.join (-23925)
        GN023P029S00.range300_4
        GN023P029S01.range300_5)))
        (Slice.join (-23761)
        (Slice.join (-23853)
        GN023P029S01.range300_6
        (Slice.join (-23809)
        GN023P029S01.range300_7
        GN023P029S01.range300_8))
        (Slice.join (-23701)
        GN023P029S01.range300_9
        (Slice.join (-23613)
        GN023P029S02.range300_10
        GN023P029S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 29 :=
    (Slice.join (-23909)
        (Slice.join (-24013)
        GN023P029S02.range400_0
        (Slice.join (-23961)
        GN023P029S02.range400_1
        GN023P029S02.range400_2))
        (Slice.join (-23849)
        GN023P029S02.range400_3
        (Slice.join (-23761)
        GN023P029S03.range400_4
        GN023P029S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN023P029Done
