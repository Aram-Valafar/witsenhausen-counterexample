import Discharge.ShapeCert.Income.GN034P018S00
import Discharge.ShapeCert.Income.GN034P018S01
import Discharge.ShapeCert.Income.GN034P018S02
import Discharge.ShapeCert.Income.GN034P018S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P018Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-34) 18 :=
    GN034P018S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 18 :=
    (Slice.join (-35153)
        (Slice.join (-35249)
        (Slice.join (-35305)
        GN034P018S00.range300_0
        (Slice.join (-35277)
        GN034P018S00.range300_1
        GN034P018S00.range300_2))
        (Slice.join (-35221)
        GN034P018S00.range300_3
        (Slice.join (-35189)
        GN034P018S00.range300_4
        GN034P018S01.range300_5)))
        (Slice.join (-35025)
        (Slice.join (-35117)
        GN034P018S01.range300_6
        (Slice.join (-35073)
        GN034P018S01.range300_7
        GN034P018S01.range300_8))
        (Slice.join (-34965)
        GN034P018S01.range300_9
        (Slice.join (-34877)
        GN034P018S02.range300_10
        GN034P018S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 18 :=
    (Slice.join (-35173)
        (Slice.join (-35277)
        GN034P018S02.range400_0
        (Slice.join (-35225)
        GN034P018S02.range400_1
        GN034P018S02.range400_2))
        (Slice.join (-35113)
        GN034P018S02.range400_3
        (Slice.join (-35025)
        GN034P018S03.range400_4
        GN034P018S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P018Done
