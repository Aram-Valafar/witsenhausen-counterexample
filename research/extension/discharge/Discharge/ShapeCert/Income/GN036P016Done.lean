import Discharge.ShapeCert.Income.GN036P016S00
import Discharge.ShapeCert.Income.GN036P016S01
import Discharge.ShapeCert.Income.GN036P016S02
import Discharge.ShapeCert.Income.GN036P016S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P016Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-36) 16 :=
    GN036P016S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 16 :=
    (Slice.join (-37201)
        (Slice.join (-37297)
        (Slice.join (-37353)
        GN036P016S00.range300_0
        (Slice.join (-37325)
        GN036P016S00.range300_1
        GN036P016S00.range300_2))
        (Slice.join (-37269)
        GN036P016S00.range300_3
        (Slice.join (-37237)
        GN036P016S00.range300_4
        GN036P016S01.range300_5)))
        (Slice.join (-37073)
        (Slice.join (-37165)
        GN036P016S01.range300_6
        (Slice.join (-37121)
        GN036P016S01.range300_7
        GN036P016S01.range300_8))
        (Slice.join (-37013)
        GN036P016S01.range300_9
        (Slice.join (-36925)
        GN036P016S02.range300_10
        GN036P016S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-36) 16 :=
    (Slice.join (-37221)
        (Slice.join (-37325)
        GN036P016S02.range400_0
        (Slice.join (-37273)
        GN036P016S02.range400_1
        GN036P016S02.range400_2))
        (Slice.join (-37161)
        GN036P016S02.range400_3
        (Slice.join (-37073)
        GN036P016S03.range400_4
        GN036P016S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P016Done
