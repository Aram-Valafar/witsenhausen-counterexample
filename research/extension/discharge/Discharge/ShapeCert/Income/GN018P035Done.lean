import Discharge.ShapeCert.Income.GN018P035S00
import Discharge.ShapeCert.Income.GN018P035S01
import Discharge.ShapeCert.Income.GN018P035S02
import Discharge.ShapeCert.Income.GN018P035S03
import Discharge.ShapeCert.Income.GN018P035S04
import Discharge.ShapeCert.Income.GN018P035S05
import Discharge.ShapeCert.Income.GN018P035S06
import Discharge.ShapeCert.Income.GN018P035S07
import Discharge.ShapeCert.Income.GN018P035S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN018P035Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-18) 35 :=
    GN018P035S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-18) 35 :=
    (Slice.join (-18289)
        (Slice.join (-18497)
        (Slice.join (-18649)
        (Slice.join (-18777)
        GN018P035S00.range300_0
        (Slice.join (-18705)
        GN018P035S00.range300_1
        GN018P035S00.range300_2))
        (Slice.join (-18565)
        (Slice.join (-18605)
        GN018P035S00.range300_3
        GN018P035S00.range300_4)
        (Slice.join (-18529)
        GN018P035S01.range300_5
        GN018P035S01.range300_6)))
        (Slice.join (-18385)
        (Slice.join (-18437)
        (Slice.join (-18465)
        GN018P035S01.range300_7
        GN018P035S01.range300_8)
        (Slice.join (-18409)
        GN018P035S01.range300_9
        GN018P035S02.range300_10))
        (Slice.join (-18337)
        (Slice.join (-18361)
        GN018P035S02.range300_11
        GN018P035S02.range300_12)
        (Slice.join (-18313)
        GN018P035S02.range300_13
        GN018P035S02.range300_14))))
        (Slice.join (-18097)
        (Slice.join (-18193)
        (Slice.join (-18241)
        (Slice.join (-18265)
        GN018P035S03.range300_15
        GN018P035S03.range300_16)
        (Slice.join (-18217)
        GN018P035S03.range300_17
        GN018P035S03.range300_18))
        (Slice.join (-18145)
        (Slice.join (-18169)
        GN018P035S03.range300_19
        GN018P035S04.range300_20)
        (Slice.join (-18121)
        GN018P035S04.range300_21
        GN018P035S04.range300_22)))
        (Slice.join (-18001)
        (Slice.join (-18049)
        (Slice.join (-18073)
        GN018P035S04.range300_23
        GN018P035S04.range300_24)
        (Slice.join (-18025)
        GN018P035S05.range300_25
        GN018P035S05.range300_26))
        (Slice.join (-17953)
        (Slice.join (-17977)
        GN018P035S05.range300_27
        GN018P035S05.range300_28)
        (Slice.join (-17929)
        GN018P035S05.range300_29
        GN018P035S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-18) 35 :=
    (Slice.join (-18281)
        (Slice.join (-18489)
        (Slice.join (-18617)
        GN018P035S06.range400_0
        (Slice.join (-18545)
        GN018P035S06.range400_1
        GN018P035S06.range400_2))
        (Slice.join (-18385)
        (Slice.join (-18437)
        GN018P035S06.range400_3
        GN018P035S06.range400_4)
        (Slice.join (-18333)
        GN018P035S07.range400_5
        GN018P035S07.range400_6)))
        (Slice.join (-18125)
        (Slice.join (-18229)
        GN018P035S07.range400_7
        (Slice.join (-18177)
        GN018P035S07.range400_8
        GN018P035S07.range400_9))
        (Slice.join (-18021)
        (Slice.join (-18073)
        GN018P035S08.range400_10
        GN018P035S08.range400_11)
        (Slice.join (-17969)
        GN018P035S08.range400_12
        GN018P035S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN018P035Done
