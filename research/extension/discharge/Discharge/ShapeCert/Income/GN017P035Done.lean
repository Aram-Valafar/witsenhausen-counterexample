import Discharge.ShapeCert.Income.GN017P035S00
import Discharge.ShapeCert.Income.GN017P035S01
import Discharge.ShapeCert.Income.GN017P035S02
import Discharge.ShapeCert.Income.GN017P035S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P035Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-17) 35 :=
    GN017P035S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 35 :=
    (Slice.join (-17745)
        (Slice.join (-17841)
        (Slice.join (-17897)
        GN017P035S00.range300_0
        (Slice.join (-17869)
        GN017P035S00.range300_1
        GN017P035S00.range300_2))
        (Slice.join (-17813)
        GN017P035S00.range300_3
        (Slice.join (-17781)
        GN017P035S00.range300_4
        GN017P035S01.range300_5)))
        (Slice.join (-17617)
        (Slice.join (-17709)
        GN017P035S01.range300_6
        (Slice.join (-17665)
        GN017P035S01.range300_7
        GN017P035S01.range300_8))
        (Slice.join (-17557)
        GN017P035S01.range300_9
        (Slice.join (-17469)
        GN017P035S02.range300_10
        GN017P035S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-17) 35 :=
    (Slice.join (-17765)
        (Slice.join (-17869)
        GN017P035S02.range400_0
        (Slice.join (-17817)
        GN017P035S02.range400_1
        GN017P035S02.range400_2))
        (Slice.join (-17705)
        GN017P035S02.range400_3
        (Slice.join (-17617)
        GN017P035S03.range400_4
        GN017P035S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P035Done
