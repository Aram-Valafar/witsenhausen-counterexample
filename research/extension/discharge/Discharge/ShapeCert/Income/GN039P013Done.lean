import Discharge.ShapeCert.Income.GN039P013S00
import Discharge.ShapeCert.Income.GN039P013S01
import Discharge.ShapeCert.Income.GN039P013S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P013Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-39) 13 :=
    GN039P013S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 13 :=
    (Slice.join (-40273)
        (Slice.join (-40369)
        (Slice.join (-40425)
        GN039P013S00.range300_0
        (Slice.join (-40397)
        GN039P013S00.range300_1
        GN039P013S00.range300_2))
        (Slice.join (-40341)
        GN039P013S00.range300_3
        (Slice.join (-40309)
        GN039P013S00.range300_4
        GN039P013S01.range300_5)))
        (Slice.join (-40145)
        (Slice.join (-40237)
        GN039P013S01.range300_6
        (Slice.join (-40193)
        GN039P013S01.range300_7
        GN039P013S01.range300_8))
        (Slice.join (-40085)
        GN039P013S01.range300_9
        (Slice.join (-39997)
        GN039P013S02.range300_10
        GN039P013S02.range300_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P013Done
