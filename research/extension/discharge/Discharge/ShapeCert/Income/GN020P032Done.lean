import Discharge.ShapeCert.Income.GN020P032S00
import Discharge.ShapeCert.Income.GN020P032S01
import Discharge.ShapeCert.Income.GN020P032S02
import Discharge.ShapeCert.Income.GN020P032S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P032Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-20) 32 :=
    GN020P032S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-20) 32 :=
    (Slice.join (-20817)
        (Slice.join (-20913)
        (Slice.join (-20969)
        GN020P032S00.range300_0
        (Slice.join (-20941)
        GN020P032S00.range300_1
        GN020P032S00.range300_2))
        (Slice.join (-20885)
        GN020P032S00.range300_3
        (Slice.join (-20853)
        GN020P032S00.range300_4
        GN020P032S01.range300_5)))
        (Slice.join (-20689)
        (Slice.join (-20781)
        GN020P032S01.range300_6
        (Slice.join (-20737)
        GN020P032S01.range300_7
        GN020P032S01.range300_8))
        (Slice.join (-20629)
        GN020P032S01.range300_9
        (Slice.join (-20541)
        GN020P032S02.range300_10
        GN020P032S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 32 :=
    (Slice.join (-20837)
        (Slice.join (-20941)
        GN020P032S02.range400_0
        (Slice.join (-20889)
        GN020P032S02.range400_1
        GN020P032S02.range400_2))
        (Slice.join (-20777)
        GN020P032S02.range400_3
        (Slice.join (-20689)
        GN020P032S03.range400_4
        GN020P032S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P032Done
