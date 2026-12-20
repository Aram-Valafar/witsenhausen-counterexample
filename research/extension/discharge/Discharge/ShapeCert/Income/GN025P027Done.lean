import Discharge.ShapeCert.Income.GN025P027S00
import Discharge.ShapeCert.Income.GN025P027S01
import Discharge.ShapeCert.Income.GN025P027S02
import Discharge.ShapeCert.Income.GN025P027S03
import Discharge.ShapeCert.Income.GN025P027S04
import Discharge.ShapeCert.Income.GN025P027S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P027Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-25) 27 :=
    GN025P027S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 27 :=
    (Slice.join (-25937)
        (Slice.join (-26033)
        (Slice.join (-26089)
        GN025P027S00.range300_0
        (Slice.join (-26061)
        GN025P027S00.range300_1
        GN025P027S00.range300_2))
        (Slice.join (-26005)
        GN025P027S00.range300_3
        (Slice.join (-25973)
        GN025P027S00.range300_4
        GN025P027S01.range300_5)))
        (Slice.join (-25809)
        (Slice.join (-25901)
        GN025P027S01.range300_6
        (Slice.join (-25857)
        GN025P027S01.range300_7
        GN025P027S01.range300_8))
        (Slice.join (-25749)
        GN025P027S01.range300_9
        (Slice.join (-25661)
        GN025P027S02.range300_10
        GN025P027S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-25) 27 :=
    (Slice.join (-25957)
        (Slice.join (-26061)
        GN025P027S02.range400_0
        (Slice.join (-26009)
        GN025P027S02.range400_1
        GN025P027S02.range400_2))
        (Slice.join (-25897)
        GN025P027S02.range400_3
        (Slice.join (-25809)
        GN025P027S03.range400_4
        GN025P027S03.range400_5)))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 27 :=
    (Slice.join (-25969)
        (Slice.join (-26041)
        (Slice.join (-26089)
        GN025P027S03.range500_0
        (Slice.join (-26065)
        GN025P027S03.range500_1
        GN025P027S03.range500_2))
        (Slice.join (-26017)
        GN025P027S03.range500_3
        (Slice.join (-25993)
        GN025P027S04.range500_4
        GN025P027S04.range500_5)))
        (Slice.join (-25897)
        (Slice.join (-25945)
        GN025P027S04.range500_6
        (Slice.join (-25921)
        GN025P027S04.range500_7
        GN025P027S04.range500_8))
        (Slice.join (-25849)
        (Slice.join (-25873)
        GN025P027S05.range500_9
        GN025P027S05.range500_10)
        (Slice.join (-25820)
        GN025P027S05.range500_11
        GN025P027S05.range500_12))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P027Done
