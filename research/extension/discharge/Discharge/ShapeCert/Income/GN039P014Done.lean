import Discharge.ShapeCert.Income.GN039P014S00
import Discharge.ShapeCert.Income.GN039P014S01
import Discharge.ShapeCert.Income.GN039P014S02
import Discharge.ShapeCert.Income.GN039P014S03
import Discharge.ShapeCert.Income.GN039P014S04
import Discharge.ShapeCert.Income.GN039P014S05
import Discharge.ShapeCert.Income.GN039P014S06
import Discharge.ShapeCert.Income.GN039P014S07

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-39) 14 :=
    GN039P014S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-39) 14 :=
    (Slice.join (-39793)
        (Slice.join (-40001)
        (Slice.join (-40153)
        (Slice.join (-40281)
        GN039P014S00.range300_0
        (Slice.join (-40209)
        GN039P014S00.range300_1
        GN039P014S00.range300_2))
        (Slice.join (-40069)
        (Slice.join (-40109)
        GN039P014S00.range300_3
        GN039P014S00.range300_4)
        (Slice.join (-40033)
        GN039P014S01.range300_5
        GN039P014S01.range300_6)))
        (Slice.join (-39889)
        (Slice.join (-39941)
        (Slice.join (-39969)
        GN039P014S01.range300_7
        GN039P014S01.range300_8)
        (Slice.join (-39913)
        GN039P014S01.range300_9
        GN039P014S02.range300_10))
        (Slice.join (-39841)
        (Slice.join (-39865)
        GN039P014S02.range300_11
        GN039P014S02.range300_12)
        (Slice.join (-39817)
        GN039P014S02.range300_13
        GN039P014S02.range300_14))))
        (Slice.join (-39601)
        (Slice.join (-39697)
        (Slice.join (-39745)
        (Slice.join (-39769)
        GN039P014S03.range300_15
        GN039P014S03.range300_16)
        (Slice.join (-39721)
        GN039P014S03.range300_17
        GN039P014S03.range300_18))
        (Slice.join (-39649)
        (Slice.join (-39673)
        GN039P014S03.range300_19
        GN039P014S04.range300_20)
        (Slice.join (-39625)
        GN039P014S04.range300_21
        GN039P014S04.range300_22)))
        (Slice.join (-39505)
        (Slice.join (-39553)
        (Slice.join (-39577)
        GN039P014S04.range300_23
        GN039P014S04.range300_24)
        (Slice.join (-39529)
        GN039P014S05.range300_25
        GN039P014S05.range300_26))
        (Slice.join (-39457)
        (Slice.join (-39481)
        GN039P014S05.range300_27
        GN039P014S05.range300_28)
        (Slice.join (-39433)
        GN039P014S05.range300_29
        GN039P014S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-39) 14 :=
    (Slice.join (-39645)
        (Slice.join (-39801)
        (Slice.join (-39865)
        GN039P014S06.range400_0
        GN039P014S06.range400_1)
        (Slice.join (-39749)
        GN039P014S06.range400_2
        (Slice.join (-39697)
        GN039P014S06.range400_3
        GN039P014S06.range400_4)))
        (Slice.join (-39541)
        (Slice.join (-39593)
        GN039P014S07.range400_5
        GN039P014S07.range400_6)
        (Slice.join (-39489)
        GN039P014S07.range400_7
        (Slice.join (-39437)
        GN039P014S07.range400_8
        GN039P014S07.range400_9))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN039P014Done
