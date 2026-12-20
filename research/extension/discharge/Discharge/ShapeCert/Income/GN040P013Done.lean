import Discharge.ShapeCert.Income.GN040P013S00
import Discharge.ShapeCert.Income.GN040P013S01
import Discharge.ShapeCert.Income.GN040P013S02
import Discharge.ShapeCert.Income.GN040P013S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN040P013Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-40) 13 :=
    GN040P013S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-40) 13 :=
    (Slice.join (-40685)
        (Slice.join (-40805)
        (Slice.join (-40893)
        (Slice.join (-40925)
        GN040P013S00.range300_0
        GN040P013S00.range300_1)
        (Slice.join (-40861)
        GN040P013S00.range300_2
        (Slice.join (-40833)
        GN040P013S00.range300_3
        GN040P013S00.range300_4)))
        (Slice.join (-40757)
        (Slice.join (-40781)
        GN040P013S01.range300_5
        GN040P013S01.range300_6)
        (Slice.join (-40733)
        GN040P013S01.range300_7
        (Slice.join (-40709)
        GN040P013S01.range300_8
        GN040P013S01.range300_9))))
        (Slice.join (-40565)
        (Slice.join (-40637)
        (Slice.join (-40661)
        GN040P013S02.range300_10
        GN040P013S02.range300_11)
        (Slice.join (-40613)
        GN040P013S02.range300_12
        (Slice.join (-40589)
        GN040P013S02.range300_13
        GN040P013S02.range300_14)))
        (Slice.join (-40517)
        (Slice.join (-40541)
        GN040P013S03.range300_15
        GN040P013S03.range300_16)
        (Slice.join (-40493)
        GN040P013S03.range300_17
        (Slice.join (-40469)
        GN040P013S03.range300_18
        GN040P013S03.range300_19)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN040P013Done
