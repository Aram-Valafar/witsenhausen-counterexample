import Discharge.ShapeCert.Income.GN030P022S00
import Discharge.ShapeCert.Income.GN030P022S01
import Discharge.ShapeCert.Income.GN030P022S02
import Discharge.ShapeCert.Income.GN030P022S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P022Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-30) 22 :=
    GN030P022S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-30) 22 :=
    (Slice.join (-31057)
        (Slice.join (-31153)
        (Slice.join (-31209)
        GN030P022S00.range300_0
        (Slice.join (-31181)
        GN030P022S00.range300_1
        GN030P022S00.range300_2))
        (Slice.join (-31125)
        GN030P022S00.range300_3
        (Slice.join (-31093)
        GN030P022S00.range300_4
        GN030P022S01.range300_5)))
        (Slice.join (-30929)
        (Slice.join (-31021)
        GN030P022S01.range300_6
        (Slice.join (-30977)
        GN030P022S01.range300_7
        GN030P022S01.range300_8))
        (Slice.join (-30869)
        GN030P022S01.range300_9
        (Slice.join (-30781)
        GN030P022S02.range300_10
        GN030P022S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-30) 22 :=
    (Slice.join (-31077)
        (Slice.join (-31181)
        GN030P022S02.range400_0
        (Slice.join (-31129)
        GN030P022S02.range400_1
        GN030P022S02.range400_2))
        (Slice.join (-31017)
        GN030P022S02.range400_3
        (Slice.join (-30929)
        GN030P022S03.range400_4
        GN030P022S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN030P022Done
