import Discharge.ShapeCert.Income.GN032P020S00
import Discharge.ShapeCert.Income.GN032P020S01
import Discharge.ShapeCert.Income.GN032P020S02
import Discharge.ShapeCert.Income.GN032P020S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P020Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-32) 20 :=
    GN032P020S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 20 :=
    (Slice.join (-33105)
        (Slice.join (-33201)
        (Slice.join (-33257)
        GN032P020S00.range300_0
        (Slice.join (-33229)
        GN032P020S00.range300_1
        GN032P020S00.range300_2))
        (Slice.join (-33173)
        GN032P020S00.range300_3
        (Slice.join (-33141)
        GN032P020S00.range300_4
        GN032P020S01.range300_5)))
        (Slice.join (-32977)
        (Slice.join (-33069)
        GN032P020S01.range300_6
        (Slice.join (-33025)
        GN032P020S01.range300_7
        GN032P020S01.range300_8))
        (Slice.join (-32917)
        GN032P020S01.range300_9
        (Slice.join (-32829)
        GN032P020S02.range300_10
        GN032P020S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 20 :=
    (Slice.join (-33125)
        (Slice.join (-33229)
        GN032P020S02.range400_0
        (Slice.join (-33177)
        GN032P020S02.range400_1
        GN032P020S02.range400_2))
        (Slice.join (-33065)
        GN032P020S02.range400_3
        (Slice.join (-32977)
        GN032P020S03.range400_4
        GN032P020S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P020Done
