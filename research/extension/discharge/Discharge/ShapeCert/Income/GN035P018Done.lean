import Discharge.ShapeCert.Income.GN035P018S00
import Discharge.ShapeCert.Income.GN035P018S01
import Discharge.ShapeCert.Income.GN035P018S02
import Discharge.ShapeCert.Income.GN035P018S03
import Discharge.ShapeCert.Income.GN035P018S04
import Discharge.ShapeCert.Income.GN035P018S05
import Discharge.ShapeCert.Income.GN035P018S06
import Discharge.ShapeCert.Income.GN035P018S07
import Discharge.ShapeCert.Income.GN035P018S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-35) 18 :=
    GN035P018S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 :=
    (Slice.join (-35697)
        (Slice.join (-35905)
        (Slice.join (-36057)
        (Slice.join (-36185)
        GN035P018S00.range300_0
        (Slice.join (-36113)
        GN035P018S00.range300_1
        GN035P018S00.range300_2))
        (Slice.join (-35973)
        (Slice.join (-36013)
        GN035P018S00.range300_3
        GN035P018S00.range300_4)
        (Slice.join (-35937)
        GN035P018S01.range300_5
        GN035P018S01.range300_6)))
        (Slice.join (-35793)
        (Slice.join (-35845)
        (Slice.join (-35873)
        GN035P018S01.range300_7
        GN035P018S01.range300_8)
        (Slice.join (-35817)
        GN035P018S01.range300_9
        GN035P018S02.range300_10))
        (Slice.join (-35745)
        (Slice.join (-35769)
        GN035P018S02.range300_11
        GN035P018S02.range300_12)
        (Slice.join (-35721)
        GN035P018S02.range300_13
        GN035P018S02.range300_14))))
        (Slice.join (-35505)
        (Slice.join (-35601)
        (Slice.join (-35649)
        (Slice.join (-35673)
        GN035P018S03.range300_15
        GN035P018S03.range300_16)
        (Slice.join (-35625)
        GN035P018S03.range300_17
        GN035P018S03.range300_18))
        (Slice.join (-35553)
        (Slice.join (-35577)
        GN035P018S03.range300_19
        GN035P018S04.range300_20)
        (Slice.join (-35529)
        GN035P018S04.range300_21
        GN035P018S04.range300_22)))
        (Slice.join (-35409)
        (Slice.join (-35457)
        (Slice.join (-35481)
        GN035P018S04.range300_23
        GN035P018S04.range300_24)
        (Slice.join (-35433)
        GN035P018S05.range300_25
        GN035P018S05.range300_26))
        (Slice.join (-35361)
        (Slice.join (-35385)
        GN035P018S05.range300_27
        GN035P018S05.range300_28)
        (Slice.join (-35337)
        GN035P018S05.range300_29
        GN035P018S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 :=
    (Slice.join (-35689)
        (Slice.join (-35897)
        (Slice.join (-36025)
        GN035P018S06.range400_0
        (Slice.join (-35953)
        GN035P018S06.range400_1
        GN035P018S06.range400_2))
        (Slice.join (-35793)
        (Slice.join (-35845)
        GN035P018S06.range400_3
        GN035P018S06.range400_4)
        (Slice.join (-35741)
        GN035P018S07.range400_5
        GN035P018S07.range400_6)))
        (Slice.join (-35533)
        (Slice.join (-35637)
        GN035P018S07.range400_7
        (Slice.join (-35585)
        GN035P018S07.range400_8
        GN035P018S07.range400_9))
        (Slice.join (-35429)
        (Slice.join (-35481)
        GN035P018S08.range400_10
        GN035P018S08.range400_11)
        (Slice.join (-35377)
        GN035P018S08.range400_12
        GN035P018S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018Done
