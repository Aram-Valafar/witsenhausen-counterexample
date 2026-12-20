import Discharge.ShapeCert.Income.GN026P026S00
import Discharge.ShapeCert.Income.GN026P026S01
import Discharge.ShapeCert.Income.GN026P026S02
import Discharge.ShapeCert.Income.GN026P026S03
import Discharge.ShapeCert.Income.GN026P026S04
import Discharge.ShapeCert.Income.GN026P026S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-26) 26 :=
    GN026P026S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-26) 26 :=
    (Slice.join (-26961)
        (Slice.join (-27057)
        (Slice.join (-27113)
        GN026P026S00.range300_0
        (Slice.join (-27085)
        GN026P026S00.range300_1
        GN026P026S00.range300_2))
        (Slice.join (-27029)
        GN026P026S00.range300_3
        (Slice.join (-26997)
        GN026P026S00.range300_4
        GN026P026S01.range300_5)))
        (Slice.join (-26833)
        (Slice.join (-26925)
        GN026P026S01.range300_6
        (Slice.join (-26881)
        GN026P026S01.range300_7
        GN026P026S01.range300_8))
        (Slice.join (-26773)
        GN026P026S01.range300_9
        (Slice.join (-26685)
        GN026P026S02.range300_10
        GN026P026S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-26) 26 :=
    (Slice.join (-26981)
        (Slice.join (-27085)
        GN026P026S02.range400_0
        (Slice.join (-27033)
        GN026P026S02.range400_1
        GN026P026S02.range400_2))
        (Slice.join (-26921)
        GN026P026S02.range400_3
        (Slice.join (-26833)
        GN026P026S03.range400_4
        GN026P026S03.range400_5)))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 :=
    (Slice.join (-26993)
        (Slice.join (-27065)
        (Slice.join (-27113)
        GN026P026S03.range500_0
        (Slice.join (-27089)
        GN026P026S03.range500_1
        GN026P026S03.range500_2))
        (Slice.join (-27041)
        GN026P026S03.range500_3
        (Slice.join (-27017)
        GN026P026S04.range500_4
        GN026P026S04.range500_5)))
        (Slice.join (-26921)
        (Slice.join (-26969)
        GN026P026S04.range500_6
        (Slice.join (-26945)
        GN026P026S04.range500_7
        GN026P026S04.range500_8))
        (Slice.join (-26873)
        (Slice.join (-26897)
        GN026P026S05.range500_9
        GN026P026S05.range500_10)
        (Slice.join (-26844)
        GN026P026S05.range500_11
        GN026P026S05.range500_12))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026Done
