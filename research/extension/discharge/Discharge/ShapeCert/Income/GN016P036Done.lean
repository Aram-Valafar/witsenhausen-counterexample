import Discharge.ShapeCert.Income.GN016P036S00
import Discharge.ShapeCert.Income.GN016P036S01
import Discharge.ShapeCert.Income.GN016P036S02
import Discharge.ShapeCert.Income.GN016P036S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN016P036Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-16) 36 :=
    GN016P036S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-16) 36 :=
    (Slice.join (-16721)
        (Slice.join (-16817)
        (Slice.join (-16873)
        GN016P036S00.range300_0
        (Slice.join (-16845)
        GN016P036S00.range300_1
        GN016P036S00.range300_2))
        (Slice.join (-16789)
        GN016P036S00.range300_3
        (Slice.join (-16757)
        GN016P036S00.range300_4
        GN016P036S01.range300_5)))
        (Slice.join (-16593)
        (Slice.join (-16685)
        GN016P036S01.range300_6
        (Slice.join (-16641)
        GN016P036S01.range300_7
        GN016P036S01.range300_8))
        (Slice.join (-16533)
        GN016P036S01.range300_9
        (Slice.join (-16445)
        GN016P036S02.range300_10
        GN016P036S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-16) 36 :=
    (Slice.join (-16741)
        (Slice.join (-16845)
        GN016P036S02.range400_0
        (Slice.join (-16793)
        GN016P036S02.range400_1
        GN016P036S02.range400_2))
        (Slice.join (-16681)
        GN016P036S02.range400_3
        (Slice.join (-16593)
        GN016P036S03.range400_4
        GN016P036S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN016P036Done
