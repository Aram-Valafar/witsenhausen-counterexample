import Discharge.ShapeCert.Income.GN027P025S00
import Discharge.ShapeCert.Income.GN027P025S01
import Discharge.ShapeCert.Income.GN027P025S02
import Discharge.ShapeCert.Income.GN027P025S03
import Discharge.ShapeCert.Income.GN027P025S04
import Discharge.ShapeCert.Income.GN027P025S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-27) 25 :=
    GN027P025S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 25 :=
    (Slice.join (-27985)
        (Slice.join (-28081)
        (Slice.join (-28137)
        GN027P025S00.range300_0
        (Slice.join (-28109)
        GN027P025S00.range300_1
        GN027P025S00.range300_2))
        (Slice.join (-28053)
        GN027P025S00.range300_3
        (Slice.join (-28021)
        GN027P025S00.range300_4
        GN027P025S01.range300_5)))
        (Slice.join (-27857)
        (Slice.join (-27949)
        GN027P025S01.range300_6
        (Slice.join (-27905)
        GN027P025S01.range300_7
        GN027P025S01.range300_8))
        (Slice.join (-27797)
        GN027P025S01.range300_9
        (Slice.join (-27709)
        GN027P025S02.range300_10
        GN027P025S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-27) 25 :=
    (Slice.join (-28005)
        (Slice.join (-28109)
        GN027P025S02.range400_0
        (Slice.join (-28057)
        GN027P025S02.range400_1
        GN027P025S02.range400_2))
        (Slice.join (-27945)
        GN027P025S02.range400_3
        (Slice.join (-27857)
        GN027P025S03.range400_4
        GN027P025S03.range400_5)))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 25 :=
    (Slice.join (-28017)
        (Slice.join (-28089)
        (Slice.join (-28137)
        GN027P025S03.range500_0
        (Slice.join (-28113)
        GN027P025S03.range500_1
        GN027P025S03.range500_2))
        (Slice.join (-28065)
        GN027P025S03.range500_3
        (Slice.join (-28041)
        GN027P025S04.range500_4
        GN027P025S04.range500_5)))
        (Slice.join (-27945)
        (Slice.join (-27993)
        GN027P025S04.range500_6
        (Slice.join (-27969)
        GN027P025S04.range500_7
        GN027P025S04.range500_8))
        (Slice.join (-27897)
        (Slice.join (-27921)
        GN027P025S05.range500_9
        GN027P025S05.range500_10)
        (Slice.join (-27868)
        GN027P025S05.range500_11
        GN027P025S05.range500_12))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P025Done
