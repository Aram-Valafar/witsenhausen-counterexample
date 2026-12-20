import Discharge.ShapeCert.Income.GN029P023S00
import Discharge.ShapeCert.Income.GN029P023S01
import Discharge.ShapeCert.Income.GN029P023S02
import Discharge.ShapeCert.Income.GN029P023S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN029P023Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-29) 23 :=
    GN029P023S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-29) 23 :=
    (Slice.join (-30033)
        (Slice.join (-30129)
        (Slice.join (-30185)
        GN029P023S00.range300_0
        (Slice.join (-30157)
        GN029P023S00.range300_1
        GN029P023S00.range300_2))
        (Slice.join (-30101)
        GN029P023S00.range300_3
        (Slice.join (-30069)
        GN029P023S00.range300_4
        GN029P023S01.range300_5)))
        (Slice.join (-29905)
        (Slice.join (-29997)
        GN029P023S01.range300_6
        (Slice.join (-29953)
        GN029P023S01.range300_7
        GN029P023S01.range300_8))
        (Slice.join (-29845)
        GN029P023S01.range300_9
        (Slice.join (-29757)
        GN029P023S02.range300_10
        GN029P023S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-29) 23 :=
    (Slice.join (-30053)
        (Slice.join (-30157)
        GN029P023S02.range400_0
        (Slice.join (-30105)
        GN029P023S02.range400_1
        GN029P023S02.range400_2))
        (Slice.join (-29993)
        GN029P023S02.range400_3
        (Slice.join (-29905)
        GN029P023S03.range400_4
        GN029P023S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN029P023Done
