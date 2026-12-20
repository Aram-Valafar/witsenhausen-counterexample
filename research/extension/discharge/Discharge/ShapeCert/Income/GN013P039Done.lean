import Discharge.ShapeCert.Income.GN013P039S00
import Discharge.ShapeCert.Income.GN013P039S01
import Discharge.ShapeCert.Income.GN013P039S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P039Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-13) 39 :=
    GN013P039S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 39 :=
    (Slice.join (-13649)
        (Slice.join (-13745)
        (Slice.join (-13801)
        GN013P039S00.range300_0
        (Slice.join (-13773)
        GN013P039S00.range300_1
        GN013P039S00.range300_2))
        (Slice.join (-13717)
        GN013P039S00.range300_3
        (Slice.join (-13685)
        GN013P039S00.range300_4
        GN013P039S01.range300_5)))
        (Slice.join (-13521)
        (Slice.join (-13613)
        GN013P039S01.range300_6
        (Slice.join (-13569)
        GN013P039S01.range300_7
        GN013P039S01.range300_8))
        (Slice.join (-13461)
        GN013P039S01.range300_9
        (Slice.join (-13373)
        GN013P039S02.range300_10
        GN013P039S02.range300_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P039Done
