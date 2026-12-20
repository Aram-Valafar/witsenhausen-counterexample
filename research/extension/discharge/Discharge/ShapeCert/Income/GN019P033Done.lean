import Discharge.ShapeCert.Income.GN019P033S00
import Discharge.ShapeCert.Income.GN019P033S01
import Discharge.ShapeCert.Income.GN019P033S02
import Discharge.ShapeCert.Income.GN019P033S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN019P033Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-19) 33 :=
    GN019P033S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-19) 33 :=
    (Slice.join (-19793)
        (Slice.join (-19889)
        (Slice.join (-19945)
        GN019P033S00.range300_0
        (Slice.join (-19917)
        GN019P033S00.range300_1
        GN019P033S00.range300_2))
        (Slice.join (-19861)
        GN019P033S00.range300_3
        (Slice.join (-19829)
        GN019P033S00.range300_4
        GN019P033S01.range300_5)))
        (Slice.join (-19665)
        (Slice.join (-19757)
        GN019P033S01.range300_6
        (Slice.join (-19713)
        GN019P033S01.range300_7
        GN019P033S01.range300_8))
        (Slice.join (-19605)
        GN019P033S01.range300_9
        (Slice.join (-19517)
        GN019P033S02.range300_10
        GN019P033S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 33 :=
    (Slice.join (-19813)
        (Slice.join (-19917)
        GN019P033S02.range400_0
        (Slice.join (-19865)
        GN019P033S02.range400_1
        GN019P033S02.range400_2))
        (Slice.join (-19753)
        GN019P033S02.range400_3
        (Slice.join (-19665)
        GN019P033S03.range400_4
        GN019P033S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN019P033Done
