import Discharge.ShapeCert.Income.GN018P034S00
import Discharge.ShapeCert.Income.GN018P034S01
import Discharge.ShapeCert.Income.GN018P034S02
import Discharge.ShapeCert.Income.GN018P034S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN018P034Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-18) 34 :=
    GN018P034S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 34 :=
    (Slice.join (-18769)
        (Slice.join (-18865)
        (Slice.join (-18921)
        GN018P034S00.range300_0
        (Slice.join (-18893)
        GN018P034S00.range300_1
        GN018P034S00.range300_2))
        (Slice.join (-18837)
        GN018P034S00.range300_3
        (Slice.join (-18805)
        GN018P034S00.range300_4
        GN018P034S01.range300_5)))
        (Slice.join (-18641)
        (Slice.join (-18733)
        GN018P034S01.range300_6
        (Slice.join (-18689)
        GN018P034S01.range300_7
        GN018P034S01.range300_8))
        (Slice.join (-18581)
        GN018P034S01.range300_9
        (Slice.join (-18493)
        GN018P034S02.range300_10
        GN018P034S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-18) 34 :=
    (Slice.join (-18789)
        (Slice.join (-18893)
        GN018P034S02.range400_0
        (Slice.join (-18841)
        GN018P034S02.range400_1
        GN018P034S02.range400_2))
        (Slice.join (-18729)
        GN018P034S02.range400_3
        (Slice.join (-18641)
        GN018P034S03.range400_4
        GN018P034S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN018P034Done
