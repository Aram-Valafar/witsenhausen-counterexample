import Discharge.ShapeCert.Income.GN019P034S00
import Discharge.ShapeCert.Income.GN019P034S01
import Discharge.ShapeCert.Income.GN019P034S02
import Discharge.ShapeCert.Income.GN019P034S03
import Discharge.ShapeCert.Income.GN019P034S04
import Discharge.ShapeCert.Income.GN019P034S05
import Discharge.ShapeCert.Income.GN019P034S06
import Discharge.ShapeCert.Income.GN019P034S07
import Discharge.ShapeCert.Income.GN019P034S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN019P034Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-19) 34 :=
    GN019P034S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-19) 34 :=
    (Slice.join (-19313)
        (Slice.join (-19521)
        (Slice.join (-19673)
        (Slice.join (-19801)
        GN019P034S00.range300_0
        (Slice.join (-19729)
        GN019P034S00.range300_1
        GN019P034S00.range300_2))
        (Slice.join (-19589)
        (Slice.join (-19629)
        GN019P034S00.range300_3
        GN019P034S00.range300_4)
        (Slice.join (-19553)
        GN019P034S01.range300_5
        GN019P034S01.range300_6)))
        (Slice.join (-19409)
        (Slice.join (-19461)
        (Slice.join (-19489)
        GN019P034S01.range300_7
        GN019P034S01.range300_8)
        (Slice.join (-19433)
        GN019P034S01.range300_9
        GN019P034S02.range300_10))
        (Slice.join (-19361)
        (Slice.join (-19385)
        GN019P034S02.range300_11
        GN019P034S02.range300_12)
        (Slice.join (-19337)
        GN019P034S02.range300_13
        GN019P034S02.range300_14))))
        (Slice.join (-19121)
        (Slice.join (-19217)
        (Slice.join (-19265)
        (Slice.join (-19289)
        GN019P034S03.range300_15
        GN019P034S03.range300_16)
        (Slice.join (-19241)
        GN019P034S03.range300_17
        GN019P034S03.range300_18))
        (Slice.join (-19169)
        (Slice.join (-19193)
        GN019P034S03.range300_19
        GN019P034S04.range300_20)
        (Slice.join (-19145)
        GN019P034S04.range300_21
        GN019P034S04.range300_22)))
        (Slice.join (-19025)
        (Slice.join (-19073)
        (Slice.join (-19097)
        GN019P034S04.range300_23
        GN019P034S04.range300_24)
        (Slice.join (-19049)
        GN019P034S05.range300_25
        GN019P034S05.range300_26))
        (Slice.join (-18977)
        (Slice.join (-19001)
        GN019P034S05.range300_27
        GN019P034S05.range300_28)
        (Slice.join (-18953)
        GN019P034S05.range300_29
        GN019P034S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 34 :=
    (Slice.join (-19305)
        (Slice.join (-19513)
        (Slice.join (-19641)
        GN019P034S06.range400_0
        (Slice.join (-19569)
        GN019P034S06.range400_1
        GN019P034S06.range400_2))
        (Slice.join (-19409)
        (Slice.join (-19461)
        GN019P034S06.range400_3
        GN019P034S06.range400_4)
        (Slice.join (-19357)
        GN019P034S07.range400_5
        GN019P034S07.range400_6)))
        (Slice.join (-19149)
        (Slice.join (-19253)
        GN019P034S07.range400_7
        (Slice.join (-19201)
        GN019P034S07.range400_8
        GN019P034S07.range400_9))
        (Slice.join (-19045)
        (Slice.join (-19097)
        GN019P034S08.range400_10
        GN019P034S08.range400_11)
        (Slice.join (-18993)
        GN019P034S08.range400_12
        GN019P034S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN019P034Done
