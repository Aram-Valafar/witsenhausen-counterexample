import Discharge.ShapeCert.Income.GN034P019S00
import Discharge.ShapeCert.Income.GN034P019S01
import Discharge.ShapeCert.Income.GN034P019S02
import Discharge.ShapeCert.Income.GN034P019S03
import Discharge.ShapeCert.Income.GN034P019S04
import Discharge.ShapeCert.Income.GN034P019S05
import Discharge.ShapeCert.Income.GN034P019S06
import Discharge.ShapeCert.Income.GN034P019S07
import Discharge.ShapeCert.Income.GN034P019S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-34) 19 :=
    GN034P019S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-34) 19 :=
    (Slice.join (-34673)
        (Slice.join (-34881)
        (Slice.join (-35033)
        (Slice.join (-35161)
        GN034P019S00.range300_0
        (Slice.join (-35089)
        GN034P019S00.range300_1
        GN034P019S00.range300_2))
        (Slice.join (-34949)
        (Slice.join (-34989)
        GN034P019S00.range300_3
        GN034P019S00.range300_4)
        (Slice.join (-34913)
        GN034P019S01.range300_5
        GN034P019S01.range300_6)))
        (Slice.join (-34769)
        (Slice.join (-34821)
        (Slice.join (-34849)
        GN034P019S01.range300_7
        GN034P019S01.range300_8)
        (Slice.join (-34793)
        GN034P019S01.range300_9
        GN034P019S02.range300_10))
        (Slice.join (-34721)
        (Slice.join (-34745)
        GN034P019S02.range300_11
        GN034P019S02.range300_12)
        (Slice.join (-34697)
        GN034P019S02.range300_13
        GN034P019S02.range300_14))))
        (Slice.join (-34481)
        (Slice.join (-34577)
        (Slice.join (-34625)
        (Slice.join (-34649)
        GN034P019S03.range300_15
        GN034P019S03.range300_16)
        (Slice.join (-34601)
        GN034P019S03.range300_17
        GN034P019S03.range300_18))
        (Slice.join (-34529)
        (Slice.join (-34553)
        GN034P019S03.range300_19
        GN034P019S04.range300_20)
        (Slice.join (-34505)
        GN034P019S04.range300_21
        GN034P019S04.range300_22)))
        (Slice.join (-34385)
        (Slice.join (-34433)
        (Slice.join (-34457)
        GN034P019S04.range300_23
        GN034P019S04.range300_24)
        (Slice.join (-34409)
        GN034P019S05.range300_25
        GN034P019S05.range300_26))
        (Slice.join (-34337)
        (Slice.join (-34361)
        GN034P019S05.range300_27
        GN034P019S05.range300_28)
        (Slice.join (-34313)
        GN034P019S05.range300_29
        GN034P019S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-34) 19 :=
    (Slice.join (-34665)
        (Slice.join (-34873)
        (Slice.join (-35001)
        GN034P019S06.range400_0
        (Slice.join (-34929)
        GN034P019S06.range400_1
        GN034P019S06.range400_2))
        (Slice.join (-34769)
        (Slice.join (-34821)
        GN034P019S06.range400_3
        GN034P019S06.range400_4)
        (Slice.join (-34717)
        GN034P019S07.range400_5
        GN034P019S07.range400_6)))
        (Slice.join (-34509)
        (Slice.join (-34613)
        GN034P019S07.range400_7
        (Slice.join (-34561)
        GN034P019S07.range400_8
        GN034P019S07.range400_9))
        (Slice.join (-34405)
        (Slice.join (-34457)
        GN034P019S08.range400_10
        GN034P019S08.range400_11)
        (Slice.join (-34353)
        GN034P019S08.range400_12
        GN034P019S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN034P019Done
