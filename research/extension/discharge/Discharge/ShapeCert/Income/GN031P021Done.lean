import Discharge.ShapeCert.Income.GN031P021S00
import Discharge.ShapeCert.Income.GN031P021S01
import Discharge.ShapeCert.Income.GN031P021S02
import Discharge.ShapeCert.Income.GN031P021S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P021Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-31) 21 :=
    GN031P021S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 21 :=
    (Slice.join (-32081)
        (Slice.join (-32177)
        (Slice.join (-32233)
        GN031P021S00.range300_0
        (Slice.join (-32205)
        GN031P021S00.range300_1
        GN031P021S00.range300_2))
        (Slice.join (-32149)
        GN031P021S00.range300_3
        (Slice.join (-32117)
        GN031P021S00.range300_4
        GN031P021S01.range300_5)))
        (Slice.join (-31953)
        (Slice.join (-32045)
        GN031P021S01.range300_6
        (Slice.join (-32001)
        GN031P021S01.range300_7
        GN031P021S01.range300_8))
        (Slice.join (-31893)
        GN031P021S01.range300_9
        (Slice.join (-31805)
        GN031P021S02.range300_10
        GN031P021S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-31) 21 :=
    (Slice.join (-32101)
        (Slice.join (-32205)
        GN031P021S02.range400_0
        (Slice.join (-32153)
        GN031P021S02.range400_1
        GN031P021S02.range400_2))
        (Slice.join (-32041)
        GN031P021S02.range400_3
        (Slice.join (-31953)
        GN031P021S03.range400_4
        GN031P021S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P021Done
