import Discharge.ShapeCert.Income.GN028P025S00
import Discharge.ShapeCert.Income.GN028P025S01
import Discharge.ShapeCert.Income.GN028P025S02
import Discharge.ShapeCert.Income.GN028P025S03
import Discharge.ShapeCert.Income.GN028P025S04
import Discharge.ShapeCert.Income.GN028P025S05
import Discharge.ShapeCert.Income.GN028P025S06
import Discharge.ShapeCert.Income.GN028P025S07
import Discharge.ShapeCert.Income.GN028P025S08
import Discharge.ShapeCert.Income.GN028P025S09
import Discharge.ShapeCert.Income.GN028P025S10
import Discharge.ShapeCert.Income.GN028P025S11
import Discharge.ShapeCert.Income.GN028P025S12
import Discharge.ShapeCert.Income.GN028P025S13
import Discharge.ShapeCert.Income.GN028P025S14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-28) 25 :=
    GN028P025S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-28) 25 :=
    (Slice.join (-28529)
        (Slice.join (-28737)
        (Slice.join (-28889)
        (Slice.join (-29017)
        GN028P025S00.range300_0
        (Slice.join (-28945)
        GN028P025S00.range300_1
        GN028P025S00.range300_2))
        (Slice.join (-28805)
        (Slice.join (-28845)
        GN028P025S00.range300_3
        GN028P025S00.range300_4)
        (Slice.join (-28769)
        GN028P025S01.range300_5
        GN028P025S01.range300_6)))
        (Slice.join (-28625)
        (Slice.join (-28677)
        (Slice.join (-28705)
        GN028P025S01.range300_7
        GN028P025S01.range300_8)
        (Slice.join (-28649)
        GN028P025S01.range300_9
        GN028P025S02.range300_10))
        (Slice.join (-28577)
        (Slice.join (-28601)
        GN028P025S02.range300_11
        GN028P025S02.range300_12)
        (Slice.join (-28553)
        GN028P025S02.range300_13
        GN028P025S02.range300_14))))
        (Slice.join (-28337)
        (Slice.join (-28433)
        (Slice.join (-28481)
        (Slice.join (-28505)
        GN028P025S03.range300_15
        GN028P025S03.range300_16)
        (Slice.join (-28457)
        GN028P025S03.range300_17
        GN028P025S03.range300_18))
        (Slice.join (-28385)
        (Slice.join (-28409)
        GN028P025S03.range300_19
        GN028P025S04.range300_20)
        (Slice.join (-28361)
        GN028P025S04.range300_21
        GN028P025S04.range300_22)))
        (Slice.join (-28241)
        (Slice.join (-28289)
        (Slice.join (-28313)
        GN028P025S04.range300_23
        GN028P025S04.range300_24)
        (Slice.join (-28265)
        GN028P025S05.range300_25
        GN028P025S05.range300_26))
        (Slice.join (-28193)
        (Slice.join (-28217)
        GN028P025S05.range300_27
        GN028P025S05.range300_28)
        (Slice.join (-28169)
        GN028P025S05.range300_29
        GN028P025S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-28) 25 :=
    (Slice.join (-28521)
        (Slice.join (-28729)
        (Slice.join (-28857)
        GN028P025S06.range400_0
        (Slice.join (-28785)
        GN028P025S06.range400_1
        GN028P025S06.range400_2))
        (Slice.join (-28625)
        (Slice.join (-28677)
        GN028P025S06.range400_3
        GN028P025S06.range400_4)
        (Slice.join (-28573)
        GN028P025S07.range400_5
        GN028P025S07.range400_6)))
        (Slice.join (-28365)
        (Slice.join (-28469)
        GN028P025S07.range400_7
        (Slice.join (-28417)
        GN028P025S07.range400_8
        GN028P025S07.range400_9))
        (Slice.join (-28261)
        (Slice.join (-28313)
        GN028P025S08.range400_10
        GN028P025S08.range400_11)
        (Slice.join (-28209)
        GN028P025S08.range400_12
        GN028P025S08.range400_13))))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 :=
    (Slice.join (-28531)
        (Slice.join (-28723)
        (Slice.join (-28819)
        (Slice.join (-28867)
        GN028P025S08.range500_0
        (Slice.join (-28843)
        GN028P025S08.range500_1
        GN028P025S09.range500_2))
        (Slice.join (-28771)
        (Slice.join (-28795)
        GN028P025S09.range500_3
        GN028P025S09.range500_4)
        (Slice.join (-28747)
        GN028P025S09.range500_5
        GN028P025S09.range500_6)))
        (Slice.join (-28627)
        (Slice.join (-28675)
        (Slice.join (-28699)
        GN028P025S10.range500_7
        GN028P025S10.range500_8)
        (Slice.join (-28651)
        GN028P025S10.range500_9
        GN028P025S10.range500_10))
        (Slice.join (-28579)
        (Slice.join (-28603)
        GN028P025S10.range500_11
        GN028P025S11.range500_12)
        (Slice.join (-28555)
        GN028P025S11.range500_13
        GN028P025S11.range500_14))))
        (Slice.join (-28339)
        (Slice.join (-28435)
        (Slice.join (-28483)
        (Slice.join (-28507)
        GN028P025S11.range500_15
        GN028P025S11.range500_16)
        (Slice.join (-28459)
        GN028P025S12.range500_17
        GN028P025S12.range500_18))
        (Slice.join (-28387)
        (Slice.join (-28411)
        GN028P025S12.range500_19
        GN028P025S12.range500_20)
        (Slice.join (-28363)
        GN028P025S12.range500_21
        GN028P025S13.range500_22)))
        (Slice.join (-28243)
        (Slice.join (-28291)
        (Slice.join (-28315)
        GN028P025S13.range500_23
        GN028P025S13.range500_24)
        (Slice.join (-28267)
        GN028P025S13.range500_25
        GN028P025S13.range500_26))
        (Slice.join (-28195)
        (Slice.join (-28219)
        GN028P025S14.range500_27
        GN028P025S14.range500_28)
        (Slice.join (-28171)
        GN028P025S14.range500_29
        GN028P025S14.range500_30)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025Done
