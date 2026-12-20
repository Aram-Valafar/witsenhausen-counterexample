import Discharge.ShapeCert.Income.GN027P026S00
import Discharge.ShapeCert.Income.GN027P026S01
import Discharge.ShapeCert.Income.GN027P026S02
import Discharge.ShapeCert.Income.GN027P026S03
import Discharge.ShapeCert.Income.GN027P026S04
import Discharge.ShapeCert.Income.GN027P026S05
import Discharge.ShapeCert.Income.GN027P026S06
import Discharge.ShapeCert.Income.GN027P026S07
import Discharge.ShapeCert.Income.GN027P026S08
import Discharge.ShapeCert.Income.GN027P026S09
import Discharge.ShapeCert.Income.GN027P026S10
import Discharge.ShapeCert.Income.GN027P026S11
import Discharge.ShapeCert.Income.GN027P026S12
import Discharge.ShapeCert.Income.GN027P026S13
import Discharge.ShapeCert.Income.GN027P026S14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-27) 26 :=
    GN027P026S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 26 :=
    (Slice.join (-27505)
        (Slice.join (-27713)
        (Slice.join (-27865)
        (Slice.join (-27993)
        GN027P026S00.range300_0
        (Slice.join (-27921)
        GN027P026S00.range300_1
        GN027P026S00.range300_2))
        (Slice.join (-27781)
        (Slice.join (-27821)
        GN027P026S00.range300_3
        GN027P026S00.range300_4)
        (Slice.join (-27745)
        GN027P026S01.range300_5
        GN027P026S01.range300_6)))
        (Slice.join (-27601)
        (Slice.join (-27653)
        (Slice.join (-27681)
        GN027P026S01.range300_7
        GN027P026S01.range300_8)
        (Slice.join (-27625)
        GN027P026S01.range300_9
        GN027P026S02.range300_10))
        (Slice.join (-27553)
        (Slice.join (-27577)
        GN027P026S02.range300_11
        GN027P026S02.range300_12)
        (Slice.join (-27529)
        GN027P026S02.range300_13
        GN027P026S02.range300_14))))
        (Slice.join (-27313)
        (Slice.join (-27409)
        (Slice.join (-27457)
        (Slice.join (-27481)
        GN027P026S03.range300_15
        GN027P026S03.range300_16)
        (Slice.join (-27433)
        GN027P026S03.range300_17
        GN027P026S03.range300_18))
        (Slice.join (-27361)
        (Slice.join (-27385)
        GN027P026S03.range300_19
        GN027P026S04.range300_20)
        (Slice.join (-27337)
        GN027P026S04.range300_21
        GN027P026S04.range300_22)))
        (Slice.join (-27217)
        (Slice.join (-27265)
        (Slice.join (-27289)
        GN027P026S04.range300_23
        GN027P026S04.range300_24)
        (Slice.join (-27241)
        GN027P026S05.range300_25
        GN027P026S05.range300_26))
        (Slice.join (-27169)
        (Slice.join (-27193)
        GN027P026S05.range300_27
        GN027P026S05.range300_28)
        (Slice.join (-27145)
        GN027P026S05.range300_29
        GN027P026S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-27) 26 :=
    (Slice.join (-27497)
        (Slice.join (-27705)
        (Slice.join (-27833)
        GN027P026S06.range400_0
        (Slice.join (-27761)
        GN027P026S06.range400_1
        GN027P026S06.range400_2))
        (Slice.join (-27601)
        (Slice.join (-27653)
        GN027P026S06.range400_3
        GN027P026S06.range400_4)
        (Slice.join (-27549)
        GN027P026S07.range400_5
        GN027P026S07.range400_6)))
        (Slice.join (-27341)
        (Slice.join (-27445)
        GN027P026S07.range400_7
        (Slice.join (-27393)
        GN027P026S07.range400_8
        GN027P026S07.range400_9))
        (Slice.join (-27237)
        (Slice.join (-27289)
        GN027P026S08.range400_10
        GN027P026S08.range400_11)
        (Slice.join (-27185)
        GN027P026S08.range400_12
        GN027P026S08.range400_13))))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 :=
    (Slice.join (-27507)
        (Slice.join (-27699)
        (Slice.join (-27795)
        (Slice.join (-27843)
        GN027P026S08.range500_0
        (Slice.join (-27819)
        GN027P026S08.range500_1
        GN027P026S09.range500_2))
        (Slice.join (-27747)
        (Slice.join (-27771)
        GN027P026S09.range500_3
        GN027P026S09.range500_4)
        (Slice.join (-27723)
        GN027P026S09.range500_5
        GN027P026S09.range500_6)))
        (Slice.join (-27603)
        (Slice.join (-27651)
        (Slice.join (-27675)
        GN027P026S10.range500_7
        GN027P026S10.range500_8)
        (Slice.join (-27627)
        GN027P026S10.range500_9
        GN027P026S10.range500_10))
        (Slice.join (-27555)
        (Slice.join (-27579)
        GN027P026S10.range500_11
        GN027P026S11.range500_12)
        (Slice.join (-27531)
        GN027P026S11.range500_13
        GN027P026S11.range500_14))))
        (Slice.join (-27315)
        (Slice.join (-27411)
        (Slice.join (-27459)
        (Slice.join (-27483)
        GN027P026S11.range500_15
        GN027P026S11.range500_16)
        (Slice.join (-27435)
        GN027P026S12.range500_17
        GN027P026S12.range500_18))
        (Slice.join (-27363)
        (Slice.join (-27387)
        GN027P026S12.range500_19
        GN027P026S12.range500_20)
        (Slice.join (-27339)
        GN027P026S12.range500_21
        GN027P026S13.range500_22)))
        (Slice.join (-27219)
        (Slice.join (-27267)
        (Slice.join (-27291)
        GN027P026S13.range500_23
        GN027P026S13.range500_24)
        (Slice.join (-27243)
        GN027P026S13.range500_25
        GN027P026S13.range500_26))
        (Slice.join (-27171)
        (Slice.join (-27195)
        GN027P026S14.range500_27
        GN027P026S14.range500_28)
        (Slice.join (-27147)
        GN027P026S14.range500_29
        GN027P026S14.range500_30)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026Done
