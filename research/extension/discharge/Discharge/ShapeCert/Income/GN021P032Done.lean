import Discharge.ShapeCert.Income.GN021P032S00
import Discharge.ShapeCert.Income.GN021P032S01
import Discharge.ShapeCert.Income.GN021P032S02
import Discharge.ShapeCert.Income.GN021P032S03
import Discharge.ShapeCert.Income.GN021P032S04
import Discharge.ShapeCert.Income.GN021P032S05
import Discharge.ShapeCert.Income.GN021P032S06
import Discharge.ShapeCert.Income.GN021P032S07
import Discharge.ShapeCert.Income.GN021P032S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P032Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-21) 32 :=
    GN021P032S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-21) 32 :=
    (Slice.join (-21361)
        (Slice.join (-21569)
        (Slice.join (-21721)
        (Slice.join (-21849)
        GN021P032S00.range300_0
        (Slice.join (-21777)
        GN021P032S00.range300_1
        GN021P032S00.range300_2))
        (Slice.join (-21637)
        (Slice.join (-21677)
        GN021P032S00.range300_3
        GN021P032S00.range300_4)
        (Slice.join (-21601)
        GN021P032S01.range300_5
        GN021P032S01.range300_6)))
        (Slice.join (-21457)
        (Slice.join (-21509)
        (Slice.join (-21537)
        GN021P032S01.range300_7
        GN021P032S01.range300_8)
        (Slice.join (-21481)
        GN021P032S01.range300_9
        GN021P032S02.range300_10))
        (Slice.join (-21409)
        (Slice.join (-21433)
        GN021P032S02.range300_11
        GN021P032S02.range300_12)
        (Slice.join (-21385)
        GN021P032S02.range300_13
        GN021P032S02.range300_14))))
        (Slice.join (-21169)
        (Slice.join (-21265)
        (Slice.join (-21313)
        (Slice.join (-21337)
        GN021P032S03.range300_15
        GN021P032S03.range300_16)
        (Slice.join (-21289)
        GN021P032S03.range300_17
        GN021P032S03.range300_18))
        (Slice.join (-21217)
        (Slice.join (-21241)
        GN021P032S03.range300_19
        GN021P032S04.range300_20)
        (Slice.join (-21193)
        GN021P032S04.range300_21
        GN021P032S04.range300_22)))
        (Slice.join (-21073)
        (Slice.join (-21121)
        (Slice.join (-21145)
        GN021P032S04.range300_23
        GN021P032S04.range300_24)
        (Slice.join (-21097)
        GN021P032S05.range300_25
        GN021P032S05.range300_26))
        (Slice.join (-21025)
        (Slice.join (-21049)
        GN021P032S05.range300_27
        GN021P032S05.range300_28)
        (Slice.join (-21001)
        GN021P032S05.range300_29
        GN021P032S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-21) 32 :=
    (Slice.join (-21353)
        (Slice.join (-21561)
        (Slice.join (-21689)
        GN021P032S06.range400_0
        (Slice.join (-21617)
        GN021P032S06.range400_1
        GN021P032S06.range400_2))
        (Slice.join (-21457)
        (Slice.join (-21509)
        GN021P032S06.range400_3
        GN021P032S06.range400_4)
        (Slice.join (-21405)
        GN021P032S07.range400_5
        GN021P032S07.range400_6)))
        (Slice.join (-21197)
        (Slice.join (-21301)
        GN021P032S07.range400_7
        (Slice.join (-21249)
        GN021P032S07.range400_8
        GN021P032S07.range400_9))
        (Slice.join (-21093)
        (Slice.join (-21145)
        GN021P032S08.range400_10
        GN021P032S08.range400_11)
        (Slice.join (-21041)
        GN021P032S08.range400_12
        GN021P032S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN021P032Done
