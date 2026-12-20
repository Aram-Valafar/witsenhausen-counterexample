import Discharge.ShapeCert.Income.GN038P014S00
import Discharge.ShapeCert.Income.GN038P014S01
import Discharge.ShapeCert.Income.GN038P014S02
import Discharge.ShapeCert.Income.GN038P014S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P014Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-38) 14 :=
    GN038P014S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-38) 14 :=
    (Slice.join (-39249)
        (Slice.join (-39345)
        (Slice.join (-39401)
        GN038P014S00.range300_0
        (Slice.join (-39373)
        GN038P014S00.range300_1
        GN038P014S00.range300_2))
        (Slice.join (-39317)
        GN038P014S00.range300_3
        (Slice.join (-39285)
        GN038P014S00.range300_4
        GN038P014S01.range300_5)))
        (Slice.join (-39121)
        (Slice.join (-39213)
        GN038P014S01.range300_6
        (Slice.join (-39169)
        GN038P014S01.range300_7
        GN038P014S01.range300_8))
        (Slice.join (-39061)
        GN038P014S01.range300_9
        (Slice.join (-38973)
        GN038P014S02.range300_10
        GN038P014S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-38) 14 :=
    (Slice.join (-39269)
        (Slice.join (-39373)
        GN038P014S02.range400_0
        (Slice.join (-39321)
        GN038P014S02.range400_1
        GN038P014S02.range400_2))
        (Slice.join (-39209)
        GN038P014S02.range400_3
        (Slice.join (-39121)
        GN038P014S03.range400_4
        GN038P014S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN038P014Done
