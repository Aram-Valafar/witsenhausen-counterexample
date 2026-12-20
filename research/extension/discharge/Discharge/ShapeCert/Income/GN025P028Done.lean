import Discharge.ShapeCert.Income.GN025P028S00
import Discharge.ShapeCert.Income.GN025P028S01
import Discharge.ShapeCert.Income.GN025P028S02
import Discharge.ShapeCert.Income.GN025P028S03
import Discharge.ShapeCert.Income.GN025P028S04
import Discharge.ShapeCert.Income.GN025P028S05
import Discharge.ShapeCert.Income.GN025P028S06
import Discharge.ShapeCert.Income.GN025P028S07
import Discharge.ShapeCert.Income.GN025P028S08
import Discharge.ShapeCert.Income.GN025P028S09
import Discharge.ShapeCert.Income.GN025P028S10
import Discharge.ShapeCert.Income.GN025P028S11
import Discharge.ShapeCert.Income.GN025P028S12
import Discharge.ShapeCert.Income.GN025P028S13
import Discharge.ShapeCert.Income.GN025P028S14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-25) 28 :=
    GN025P028S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-25) 28 :=
    (Slice.join (-25457)
        (Slice.join (-25665)
        (Slice.join (-25817)
        (Slice.join (-25945)
        GN025P028S00.range300_0
        (Slice.join (-25873)
        GN025P028S00.range300_1
        GN025P028S00.range300_2))
        (Slice.join (-25733)
        (Slice.join (-25773)
        GN025P028S00.range300_3
        GN025P028S00.range300_4)
        (Slice.join (-25697)
        GN025P028S01.range300_5
        GN025P028S01.range300_6)))
        (Slice.join (-25553)
        (Slice.join (-25605)
        (Slice.join (-25633)
        GN025P028S01.range300_7
        GN025P028S01.range300_8)
        (Slice.join (-25577)
        GN025P028S01.range300_9
        GN025P028S02.range300_10))
        (Slice.join (-25505)
        (Slice.join (-25529)
        GN025P028S02.range300_11
        GN025P028S02.range300_12)
        (Slice.join (-25481)
        GN025P028S02.range300_13
        GN025P028S02.range300_14))))
        (Slice.join (-25265)
        (Slice.join (-25361)
        (Slice.join (-25409)
        (Slice.join (-25433)
        GN025P028S03.range300_15
        GN025P028S03.range300_16)
        (Slice.join (-25385)
        GN025P028S03.range300_17
        GN025P028S03.range300_18))
        (Slice.join (-25313)
        (Slice.join (-25337)
        GN025P028S03.range300_19
        GN025P028S04.range300_20)
        (Slice.join (-25289)
        GN025P028S04.range300_21
        GN025P028S04.range300_22)))
        (Slice.join (-25169)
        (Slice.join (-25217)
        (Slice.join (-25241)
        GN025P028S04.range300_23
        GN025P028S04.range300_24)
        (Slice.join (-25193)
        GN025P028S05.range300_25
        GN025P028S05.range300_26))
        (Slice.join (-25121)
        (Slice.join (-25145)
        GN025P028S05.range300_27
        GN025P028S05.range300_28)
        (Slice.join (-25097)
        GN025P028S05.range300_29
        GN025P028S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-25) 28 :=
    (Slice.join (-25449)
        (Slice.join (-25657)
        (Slice.join (-25785)
        GN025P028S06.range400_0
        (Slice.join (-25713)
        GN025P028S06.range400_1
        GN025P028S06.range400_2))
        (Slice.join (-25553)
        (Slice.join (-25605)
        GN025P028S06.range400_3
        GN025P028S06.range400_4)
        (Slice.join (-25501)
        GN025P028S07.range400_5
        GN025P028S07.range400_6)))
        (Slice.join (-25293)
        (Slice.join (-25397)
        GN025P028S07.range400_7
        (Slice.join (-25345)
        GN025P028S07.range400_8
        GN025P028S07.range400_9))
        (Slice.join (-25189)
        (Slice.join (-25241)
        GN025P028S08.range400_10
        GN025P028S08.range400_11)
        (Slice.join (-25137)
        GN025P028S08.range400_12
        GN025P028S08.range400_13))))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 :=
    (Slice.join (-25459)
        (Slice.join (-25651)
        (Slice.join (-25747)
        (Slice.join (-25795)
        GN025P028S08.range500_0
        (Slice.join (-25771)
        GN025P028S08.range500_1
        GN025P028S09.range500_2))
        (Slice.join (-25699)
        (Slice.join (-25723)
        GN025P028S09.range500_3
        GN025P028S09.range500_4)
        (Slice.join (-25675)
        GN025P028S09.range500_5
        GN025P028S09.range500_6)))
        (Slice.join (-25555)
        (Slice.join (-25603)
        (Slice.join (-25627)
        GN025P028S10.range500_7
        GN025P028S10.range500_8)
        (Slice.join (-25579)
        GN025P028S10.range500_9
        GN025P028S10.range500_10))
        (Slice.join (-25507)
        (Slice.join (-25531)
        GN025P028S10.range500_11
        GN025P028S11.range500_12)
        (Slice.join (-25483)
        GN025P028S11.range500_13
        GN025P028S11.range500_14))))
        (Slice.join (-25267)
        (Slice.join (-25363)
        (Slice.join (-25411)
        (Slice.join (-25435)
        GN025P028S11.range500_15
        GN025P028S11.range500_16)
        (Slice.join (-25387)
        GN025P028S12.range500_17
        GN025P028S12.range500_18))
        (Slice.join (-25315)
        (Slice.join (-25339)
        GN025P028S12.range500_19
        GN025P028S12.range500_20)
        (Slice.join (-25291)
        GN025P028S12.range500_21
        GN025P028S13.range500_22)))
        (Slice.join (-25171)
        (Slice.join (-25219)
        (Slice.join (-25243)
        GN025P028S13.range500_23
        GN025P028S13.range500_24)
        (Slice.join (-25195)
        GN025P028S13.range500_25
        GN025P028S13.range500_26))
        (Slice.join (-25123)
        (Slice.join (-25147)
        GN025P028S14.range500_27
        GN025P028S14.range500_28)
        (Slice.join (-25099)
        GN025P028S14.range500_29
        GN025P028S14.range500_30)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028Done
