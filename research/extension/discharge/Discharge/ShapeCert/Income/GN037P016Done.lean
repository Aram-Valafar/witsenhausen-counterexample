import Discharge.ShapeCert.Income.GN037P016S00
import Discharge.ShapeCert.Income.GN037P016S01
import Discharge.ShapeCert.Income.GN037P016S02
import Discharge.ShapeCert.Income.GN037P016S03
import Discharge.ShapeCert.Income.GN037P016S04
import Discharge.ShapeCert.Income.GN037P016S05
import Discharge.ShapeCert.Income.GN037P016S06
import Discharge.ShapeCert.Income.GN037P016S07
import Discharge.ShapeCert.Income.GN037P016S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P016Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-37) 16 :=
    GN037P016S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-37) 16 :=
    (Slice.join (-37745)
        (Slice.join (-37953)
        (Slice.join (-38105)
        (Slice.join (-38233)
        GN037P016S00.range300_0
        (Slice.join (-38161)
        GN037P016S00.range300_1
        GN037P016S00.range300_2))
        (Slice.join (-38021)
        (Slice.join (-38061)
        GN037P016S00.range300_3
        GN037P016S00.range300_4)
        (Slice.join (-37985)
        GN037P016S01.range300_5
        GN037P016S01.range300_6)))
        (Slice.join (-37841)
        (Slice.join (-37893)
        (Slice.join (-37921)
        GN037P016S01.range300_7
        GN037P016S01.range300_8)
        (Slice.join (-37865)
        GN037P016S01.range300_9
        GN037P016S02.range300_10))
        (Slice.join (-37793)
        (Slice.join (-37817)
        GN037P016S02.range300_11
        GN037P016S02.range300_12)
        (Slice.join (-37769)
        GN037P016S02.range300_13
        GN037P016S02.range300_14))))
        (Slice.join (-37553)
        (Slice.join (-37649)
        (Slice.join (-37697)
        (Slice.join (-37721)
        GN037P016S03.range300_15
        GN037P016S03.range300_16)
        (Slice.join (-37673)
        GN037P016S03.range300_17
        GN037P016S03.range300_18))
        (Slice.join (-37601)
        (Slice.join (-37625)
        GN037P016S03.range300_19
        GN037P016S04.range300_20)
        (Slice.join (-37577)
        GN037P016S04.range300_21
        GN037P016S04.range300_22)))
        (Slice.join (-37457)
        (Slice.join (-37505)
        (Slice.join (-37529)
        GN037P016S04.range300_23
        GN037P016S04.range300_24)
        (Slice.join (-37481)
        GN037P016S05.range300_25
        GN037P016S05.range300_26))
        (Slice.join (-37409)
        (Slice.join (-37433)
        GN037P016S05.range300_27
        GN037P016S05.range300_28)
        (Slice.join (-37385)
        GN037P016S05.range300_29
        GN037P016S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-37) 16 :=
    (Slice.join (-37737)
        (Slice.join (-37945)
        (Slice.join (-38073)
        GN037P016S06.range400_0
        (Slice.join (-38001)
        GN037P016S06.range400_1
        GN037P016S06.range400_2))
        (Slice.join (-37841)
        (Slice.join (-37893)
        GN037P016S06.range400_3
        GN037P016S06.range400_4)
        (Slice.join (-37789)
        GN037P016S07.range400_5
        GN037P016S07.range400_6)))
        (Slice.join (-37581)
        (Slice.join (-37685)
        GN037P016S07.range400_7
        (Slice.join (-37633)
        GN037P016S07.range400_8
        GN037P016S07.range400_9))
        (Slice.join (-37477)
        (Slice.join (-37529)
        GN037P016S08.range400_10
        GN037P016S08.range400_11)
        (Slice.join (-37425)
        GN037P016S08.range400_12
        GN037P016S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN037P016Done
