import Discharge.ShapeCert.Income.GN032P021S00
import Discharge.ShapeCert.Income.GN032P021S01
import Discharge.ShapeCert.Income.GN032P021S02
import Discharge.ShapeCert.Income.GN032P021S03
import Discharge.ShapeCert.Income.GN032P021S04
import Discharge.ShapeCert.Income.GN032P021S05
import Discharge.ShapeCert.Income.GN032P021S06
import Discharge.ShapeCert.Income.GN032P021S07
import Discharge.ShapeCert.Income.GN032P021S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P021Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-32) 21 :=
    GN032P021S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-32) 21 :=
    (Slice.join (-32625)
        (Slice.join (-32833)
        (Slice.join (-32985)
        (Slice.join (-33113)
        GN032P021S00.range300_0
        (Slice.join (-33041)
        GN032P021S00.range300_1
        GN032P021S00.range300_2))
        (Slice.join (-32901)
        (Slice.join (-32941)
        GN032P021S00.range300_3
        GN032P021S00.range300_4)
        (Slice.join (-32865)
        GN032P021S01.range300_5
        GN032P021S01.range300_6)))
        (Slice.join (-32721)
        (Slice.join (-32773)
        (Slice.join (-32801)
        GN032P021S01.range300_7
        GN032P021S01.range300_8)
        (Slice.join (-32745)
        GN032P021S01.range300_9
        GN032P021S02.range300_10))
        (Slice.join (-32673)
        (Slice.join (-32697)
        GN032P021S02.range300_11
        GN032P021S02.range300_12)
        (Slice.join (-32649)
        GN032P021S02.range300_13
        GN032P021S02.range300_14))))
        (Slice.join (-32433)
        (Slice.join (-32529)
        (Slice.join (-32577)
        (Slice.join (-32601)
        GN032P021S03.range300_15
        GN032P021S03.range300_16)
        (Slice.join (-32553)
        GN032P021S03.range300_17
        GN032P021S03.range300_18))
        (Slice.join (-32481)
        (Slice.join (-32505)
        GN032P021S03.range300_19
        GN032P021S04.range300_20)
        (Slice.join (-32457)
        GN032P021S04.range300_21
        GN032P021S04.range300_22)))
        (Slice.join (-32337)
        (Slice.join (-32385)
        (Slice.join (-32409)
        GN032P021S04.range300_23
        GN032P021S04.range300_24)
        (Slice.join (-32361)
        GN032P021S05.range300_25
        GN032P021S05.range300_26))
        (Slice.join (-32289)
        (Slice.join (-32313)
        GN032P021S05.range300_27
        GN032P021S05.range300_28)
        (Slice.join (-32265)
        GN032P021S05.range300_29
        GN032P021S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-32) 21 :=
    (Slice.join (-32617)
        (Slice.join (-32825)
        (Slice.join (-32953)
        GN032P021S06.range400_0
        (Slice.join (-32881)
        GN032P021S06.range400_1
        GN032P021S06.range400_2))
        (Slice.join (-32721)
        (Slice.join (-32773)
        GN032P021S06.range400_3
        GN032P021S06.range400_4)
        (Slice.join (-32669)
        GN032P021S07.range400_5
        GN032P021S07.range400_6)))
        (Slice.join (-32461)
        (Slice.join (-32565)
        GN032P021S07.range400_7
        (Slice.join (-32513)
        GN032P021S07.range400_8
        GN032P021S07.range400_9))
        (Slice.join (-32357)
        (Slice.join (-32409)
        GN032P021S08.range400_10
        GN032P021S08.range400_11)
        (Slice.join (-32305)
        GN032P021S08.range400_12
        GN032P021S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN032P021Done
