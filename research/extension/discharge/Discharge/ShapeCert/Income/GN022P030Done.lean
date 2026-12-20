import Discharge.ShapeCert.Income.GN022P030S00
import Discharge.ShapeCert.Income.GN022P030S01
import Discharge.ShapeCert.Income.GN022P030S02
import Discharge.ShapeCert.Income.GN022P030S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P030Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-22) 30 :=
    GN022P030S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-22) 30 :=
    (Slice.join (-22865)
        (Slice.join (-22961)
        (Slice.join (-23017)
        GN022P030S00.range300_0
        (Slice.join (-22989)
        GN022P030S00.range300_1
        GN022P030S00.range300_2))
        (Slice.join (-22933)
        GN022P030S00.range300_3
        (Slice.join (-22901)
        GN022P030S00.range300_4
        GN022P030S01.range300_5)))
        (Slice.join (-22737)
        (Slice.join (-22829)
        GN022P030S01.range300_6
        (Slice.join (-22785)
        GN022P030S01.range300_7
        GN022P030S01.range300_8))
        (Slice.join (-22677)
        GN022P030S01.range300_9
        (Slice.join (-22589)
        GN022P030S02.range300_10
        GN022P030S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-22) 30 :=
    (Slice.join (-22885)
        (Slice.join (-22989)
        GN022P030S02.range400_0
        (Slice.join (-22937)
        GN022P030S02.range400_1
        GN022P030S02.range400_2))
        (Slice.join (-22825)
        GN022P030S02.range400_3
        (Slice.join (-22737)
        GN022P030S03.range400_4
        GN022P030S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN022P030Done
