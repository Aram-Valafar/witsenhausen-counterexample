import Discharge.ShapeCert.Income.GN021P031S00
import Discharge.ShapeCert.Income.GN021P031S01
import Discharge.ShapeCert.Income.GN021P031S02
import Discharge.ShapeCert.Income.GN021P031S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P031Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-21) 31 :=
    GN021P031S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 31 :=
    (Slice.join (-21841)
        (Slice.join (-21937)
        (Slice.join (-21993)
        GN021P031S00.range300_0
        (Slice.join (-21965)
        GN021P031S00.range300_1
        GN021P031S00.range300_2))
        (Slice.join (-21909)
        GN021P031S00.range300_3
        (Slice.join (-21877)
        GN021P031S00.range300_4
        GN021P031S01.range300_5)))
        (Slice.join (-21713)
        (Slice.join (-21805)
        GN021P031S01.range300_6
        (Slice.join (-21761)
        GN021P031S01.range300_7
        GN021P031S01.range300_8))
        (Slice.join (-21653)
        GN021P031S01.range300_9
        (Slice.join (-21565)
        GN021P031S02.range300_10
        GN021P031S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 31 :=
    (Slice.join (-21861)
        (Slice.join (-21965)
        GN021P031S02.range400_0
        (Slice.join (-21913)
        GN021P031S02.range400_1
        GN021P031S02.range400_2))
        (Slice.join (-21801)
        GN021P031S02.range400_3
        (Slice.join (-21713)
        GN021P031S03.range400_4
        GN021P031S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P031Done
