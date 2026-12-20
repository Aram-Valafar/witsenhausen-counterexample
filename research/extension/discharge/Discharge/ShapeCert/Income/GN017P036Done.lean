import Discharge.ShapeCert.Income.GN017P036S00
import Discharge.ShapeCert.Income.GN017P036S01
import Discharge.ShapeCert.Income.GN017P036S02
import Discharge.ShapeCert.Income.GN017P036S03
import Discharge.ShapeCert.Income.GN017P036S04
import Discharge.ShapeCert.Income.GN017P036S05
import Discharge.ShapeCert.Income.GN017P036S06
import Discharge.ShapeCert.Income.GN017P036S07
import Discharge.ShapeCert.Income.GN017P036S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P036Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-17) 36 :=
    GN017P036S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 36 :=
    (Slice.join (-17265)
        (Slice.join (-17473)
        (Slice.join (-17625)
        (Slice.join (-17753)
        GN017P036S00.range300_0
        (Slice.join (-17681)
        GN017P036S00.range300_1
        GN017P036S00.range300_2))
        (Slice.join (-17541)
        (Slice.join (-17581)
        GN017P036S00.range300_3
        GN017P036S00.range300_4)
        (Slice.join (-17505)
        GN017P036S01.range300_5
        GN017P036S01.range300_6)))
        (Slice.join (-17361)
        (Slice.join (-17413)
        (Slice.join (-17441)
        GN017P036S01.range300_7
        GN017P036S01.range300_8)
        (Slice.join (-17385)
        GN017P036S01.range300_9
        GN017P036S02.range300_10))
        (Slice.join (-17313)
        (Slice.join (-17337)
        GN017P036S02.range300_11
        GN017P036S02.range300_12)
        (Slice.join (-17289)
        GN017P036S02.range300_13
        GN017P036S02.range300_14))))
        (Slice.join (-17073)
        (Slice.join (-17169)
        (Slice.join (-17217)
        (Slice.join (-17241)
        GN017P036S03.range300_15
        GN017P036S03.range300_16)
        (Slice.join (-17193)
        GN017P036S03.range300_17
        GN017P036S03.range300_18))
        (Slice.join (-17121)
        (Slice.join (-17145)
        GN017P036S03.range300_19
        GN017P036S04.range300_20)
        (Slice.join (-17097)
        GN017P036S04.range300_21
        GN017P036S04.range300_22)))
        (Slice.join (-16977)
        (Slice.join (-17025)
        (Slice.join (-17049)
        GN017P036S04.range300_23
        GN017P036S04.range300_24)
        (Slice.join (-17001)
        GN017P036S05.range300_25
        GN017P036S05.range300_26))
        (Slice.join (-16929)
        (Slice.join (-16953)
        GN017P036S05.range300_27
        GN017P036S05.range300_28)
        (Slice.join (-16905)
        GN017P036S05.range300_29
        GN017P036S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-17) 36 :=
    (Slice.join (-17257)
        (Slice.join (-17465)
        (Slice.join (-17593)
        GN017P036S06.range400_0
        (Slice.join (-17521)
        GN017P036S06.range400_1
        GN017P036S06.range400_2))
        (Slice.join (-17361)
        (Slice.join (-17413)
        GN017P036S06.range400_3
        GN017P036S06.range400_4)
        (Slice.join (-17309)
        GN017P036S07.range400_5
        GN017P036S07.range400_6)))
        (Slice.join (-17101)
        (Slice.join (-17205)
        GN017P036S07.range400_7
        (Slice.join (-17153)
        GN017P036S07.range400_8
        GN017P036S07.range400_9))
        (Slice.join (-16997)
        (Slice.join (-17049)
        GN017P036S08.range400_10
        GN017P036S08.range400_11)
        (Slice.join (-16945)
        GN017P036S08.range400_12
        GN017P036S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P036Done
