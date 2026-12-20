import Discharge.ShapeCert.Income.GN031P022S00
import Discharge.ShapeCert.Income.GN031P022S01
import Discharge.ShapeCert.Income.GN031P022S02
import Discharge.ShapeCert.Income.GN031P022S03
import Discharge.ShapeCert.Income.GN031P022S04
import Discharge.ShapeCert.Income.GN031P022S05
import Discharge.ShapeCert.Income.GN031P022S06
import Discharge.ShapeCert.Income.GN031P022S07
import Discharge.ShapeCert.Income.GN031P022S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P022Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-31) 22 :=
    GN031P022S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-31) 22 :=
    (Slice.join (-31601)
        (Slice.join (-31809)
        (Slice.join (-31961)
        (Slice.join (-32089)
        GN031P022S00.range300_0
        (Slice.join (-32017)
        GN031P022S00.range300_1
        GN031P022S00.range300_2))
        (Slice.join (-31877)
        (Slice.join (-31917)
        GN031P022S00.range300_3
        GN031P022S00.range300_4)
        (Slice.join (-31841)
        GN031P022S01.range300_5
        GN031P022S01.range300_6)))
        (Slice.join (-31697)
        (Slice.join (-31749)
        (Slice.join (-31777)
        GN031P022S01.range300_7
        GN031P022S01.range300_8)
        (Slice.join (-31721)
        GN031P022S01.range300_9
        GN031P022S02.range300_10))
        (Slice.join (-31649)
        (Slice.join (-31673)
        GN031P022S02.range300_11
        GN031P022S02.range300_12)
        (Slice.join (-31625)
        GN031P022S02.range300_13
        GN031P022S02.range300_14))))
        (Slice.join (-31409)
        (Slice.join (-31505)
        (Slice.join (-31553)
        (Slice.join (-31577)
        GN031P022S03.range300_15
        GN031P022S03.range300_16)
        (Slice.join (-31529)
        GN031P022S03.range300_17
        GN031P022S03.range300_18))
        (Slice.join (-31457)
        (Slice.join (-31481)
        GN031P022S03.range300_19
        GN031P022S04.range300_20)
        (Slice.join (-31433)
        GN031P022S04.range300_21
        GN031P022S04.range300_22)))
        (Slice.join (-31313)
        (Slice.join (-31361)
        (Slice.join (-31385)
        GN031P022S04.range300_23
        GN031P022S04.range300_24)
        (Slice.join (-31337)
        GN031P022S05.range300_25
        GN031P022S05.range300_26))
        (Slice.join (-31265)
        (Slice.join (-31289)
        GN031P022S05.range300_27
        GN031P022S05.range300_28)
        (Slice.join (-31241)
        GN031P022S05.range300_29
        GN031P022S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-31) 22 :=
    (Slice.join (-31593)
        (Slice.join (-31801)
        (Slice.join (-31929)
        GN031P022S06.range400_0
        (Slice.join (-31857)
        GN031P022S06.range400_1
        GN031P022S06.range400_2))
        (Slice.join (-31697)
        (Slice.join (-31749)
        GN031P022S06.range400_3
        GN031P022S06.range400_4)
        (Slice.join (-31645)
        GN031P022S07.range400_5
        GN031P022S07.range400_6)))
        (Slice.join (-31437)
        (Slice.join (-31541)
        GN031P022S07.range400_7
        (Slice.join (-31489)
        GN031P022S07.range400_8
        GN031P022S07.range400_9))
        (Slice.join (-31333)
        (Slice.join (-31385)
        GN031P022S08.range400_10
        GN031P022S08.range400_11)
        (Slice.join (-31281)
        GN031P022S08.range400_12
        GN031P022S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN031P022Done
