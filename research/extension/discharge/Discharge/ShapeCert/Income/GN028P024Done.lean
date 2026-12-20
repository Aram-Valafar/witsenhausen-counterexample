import Discharge.ShapeCert.Income.GN028P024S00
import Discharge.ShapeCert.Income.GN028P024S01
import Discharge.ShapeCert.Income.GN028P024S02
import Discharge.ShapeCert.Income.GN028P024S03
import Discharge.ShapeCert.Income.GN028P024S04
import Discharge.ShapeCert.Income.GN028P024S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-28) 24 :=
    GN028P024S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 24 :=
    (Slice.join (-29009)
        (Slice.join (-29105)
        (Slice.join (-29161)
        GN028P024S00.range300_0
        (Slice.join (-29133)
        GN028P024S00.range300_1
        GN028P024S00.range300_2))
        (Slice.join (-29077)
        GN028P024S00.range300_3
        (Slice.join (-29045)
        GN028P024S00.range300_4
        GN028P024S01.range300_5)))
        (Slice.join (-28881)
        (Slice.join (-28973)
        GN028P024S01.range300_6
        (Slice.join (-28929)
        GN028P024S01.range300_7
        GN028P024S01.range300_8))
        (Slice.join (-28821)
        GN028P024S01.range300_9
        (Slice.join (-28733)
        GN028P024S02.range300_10
        GN028P024S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 24 :=
    (Slice.join (-29029)
        (Slice.join (-29133)
        GN028P024S02.range400_0
        (Slice.join (-29081)
        GN028P024S02.range400_1
        GN028P024S02.range400_2))
        (Slice.join (-28969)
        GN028P024S02.range400_3
        (Slice.join (-28881)
        GN028P024S03.range400_4
        GN028P024S03.range400_5)))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 24 :=
    (Slice.join (-29041)
        (Slice.join (-29113)
        (Slice.join (-29161)
        GN028P024S03.range500_0
        (Slice.join (-29137)
        GN028P024S03.range500_1
        GN028P024S03.range500_2))
        (Slice.join (-29089)
        GN028P024S03.range500_3
        (Slice.join (-29065)
        GN028P024S04.range500_4
        GN028P024S04.range500_5)))
        (Slice.join (-28969)
        (Slice.join (-29017)
        GN028P024S04.range500_6
        (Slice.join (-28993)
        GN028P024S04.range500_7
        GN028P024S04.range500_8))
        (Slice.join (-28921)
        (Slice.join (-28945)
        GN028P024S05.range500_9
        GN028P024S05.range500_10)
        (Slice.join (-28892)
        GN028P024S05.range500_11
        GN028P024S05.range500_12))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P024Done
