import Discharge.ShapeCert.Income.GN024P029S00
import Discharge.ShapeCert.Income.GN024P029S01
import Discharge.ShapeCert.Income.GN024P029S02
import Discharge.ShapeCert.Income.GN024P029S03
import Discharge.ShapeCert.Income.GN024P029S04
import Discharge.ShapeCert.Income.GN024P029S05
import Discharge.ShapeCert.Income.GN024P029S06
import Discharge.ShapeCert.Income.GN024P029S07
import Discharge.ShapeCert.Income.GN024P029S08
import Discharge.ShapeCert.Income.GN024P029S09

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-24) 29 :=
    GN024P029S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 29 :=
    (Slice.join (-24433)
        (Slice.join (-24641)
        (Slice.join (-24793)
        (Slice.join (-24921)
        GN024P029S00.range300_0
        (Slice.join (-24849)
        GN024P029S00.range300_1
        GN024P029S00.range300_2))
        (Slice.join (-24709)
        (Slice.join (-24749)
        GN024P029S00.range300_3
        GN024P029S00.range300_4)
        (Slice.join (-24673)
        GN024P029S01.range300_5
        GN024P029S01.range300_6)))
        (Slice.join (-24529)
        (Slice.join (-24581)
        (Slice.join (-24609)
        GN024P029S01.range300_7
        GN024P029S01.range300_8)
        (Slice.join (-24553)
        GN024P029S01.range300_9
        GN024P029S02.range300_10))
        (Slice.join (-24481)
        (Slice.join (-24505)
        GN024P029S02.range300_11
        GN024P029S02.range300_12)
        (Slice.join (-24457)
        GN024P029S02.range300_13
        GN024P029S02.range300_14))))
        (Slice.join (-24241)
        (Slice.join (-24337)
        (Slice.join (-24385)
        (Slice.join (-24409)
        GN024P029S03.range300_15
        GN024P029S03.range300_16)
        (Slice.join (-24361)
        GN024P029S03.range300_17
        GN024P029S03.range300_18))
        (Slice.join (-24289)
        (Slice.join (-24313)
        GN024P029S03.range300_19
        GN024P029S04.range300_20)
        (Slice.join (-24265)
        GN024P029S04.range300_21
        GN024P029S04.range300_22)))
        (Slice.join (-24145)
        (Slice.join (-24193)
        (Slice.join (-24217)
        GN024P029S04.range300_23
        GN024P029S04.range300_24)
        (Slice.join (-24169)
        GN024P029S05.range300_25
        GN024P029S05.range300_26))
        (Slice.join (-24097)
        (Slice.join (-24121)
        GN024P029S05.range300_27
        GN024P029S05.range300_28)
        (Slice.join (-24073)
        GN024P029S05.range300_29
        GN024P029S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-24) 29 :=
    (Slice.join (-24425)
        (Slice.join (-24633)
        (Slice.join (-24761)
        GN024P029S06.range400_0
        (Slice.join (-24689)
        GN024P029S06.range400_1
        GN024P029S06.range400_2))
        (Slice.join (-24529)
        (Slice.join (-24581)
        GN024P029S06.range400_3
        GN024P029S06.range400_4)
        (Slice.join (-24477)
        GN024P029S07.range400_5
        GN024P029S07.range400_6)))
        (Slice.join (-24269)
        (Slice.join (-24373)
        GN024P029S07.range400_7
        (Slice.join (-24321)
        GN024P029S07.range400_8
        GN024P029S07.range400_9))
        (Slice.join (-24165)
        (Slice.join (-24217)
        GN024P029S08.range400_10
        GN024P029S08.range400_11)
        (Slice.join (-24113)
        GN024P029S08.range400_12
        GN024P029S08.range400_13))))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 29 :=
    (Slice.join (-24771)
        GN024P029S08.range500_0
        (Slice.join (-24746)
        GN024P029S08.range500_1
        GN024P029S09.range500_2))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P029Done
