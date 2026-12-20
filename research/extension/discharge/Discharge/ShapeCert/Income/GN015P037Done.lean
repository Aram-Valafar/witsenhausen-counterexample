import Discharge.ShapeCert.Income.GN015P037S00
import Discharge.ShapeCert.Income.GN015P037S01
import Discharge.ShapeCert.Income.GN015P037S02
import Discharge.ShapeCert.Income.GN015P037S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN015P037Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-15) 37 :=
    GN015P037S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-15) 37 :=
    (Slice.join (-15697)
        (Slice.join (-15793)
        (Slice.join (-15849)
        GN015P037S00.range300_0
        (Slice.join (-15821)
        GN015P037S00.range300_1
        GN015P037S00.range300_2))
        (Slice.join (-15765)
        GN015P037S00.range300_3
        (Slice.join (-15733)
        GN015P037S00.range300_4
        GN015P037S01.range300_5)))
        (Slice.join (-15569)
        (Slice.join (-15661)
        GN015P037S01.range300_6
        (Slice.join (-15617)
        GN015P037S01.range300_7
        GN015P037S01.range300_8))
        (Slice.join (-15509)
        GN015P037S01.range300_9
        (Slice.join (-15421)
        GN015P037S02.range300_10
        GN015P037S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-15) 37 :=
    (Slice.join (-15717)
        (Slice.join (-15821)
        GN015P037S02.range400_0
        (Slice.join (-15769)
        GN015P037S02.range400_1
        GN015P037S02.range400_2))
        (Slice.join (-15657)
        GN015P037S02.range400_3
        (Slice.join (-15569)
        GN015P037S03.range400_4
        GN015P037S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN015P037Done
