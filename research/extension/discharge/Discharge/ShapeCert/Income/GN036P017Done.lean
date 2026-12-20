import Discharge.ShapeCert.Income.GN036P017S00
import Discharge.ShapeCert.Income.GN036P017S01
import Discharge.ShapeCert.Income.GN036P017S02
import Discharge.ShapeCert.Income.GN036P017S03
import Discharge.ShapeCert.Income.GN036P017S04
import Discharge.ShapeCert.Income.GN036P017S05
import Discharge.ShapeCert.Income.GN036P017S06
import Discharge.ShapeCert.Income.GN036P017S07
import Discharge.ShapeCert.Income.GN036P017S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P017Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-36) 17 :=
    GN036P017S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-36) 17 :=
    (Slice.join (-36721)
        (Slice.join (-36929)
        (Slice.join (-37081)
        (Slice.join (-37209)
        GN036P017S00.range300_0
        (Slice.join (-37137)
        GN036P017S00.range300_1
        GN036P017S00.range300_2))
        (Slice.join (-36997)
        (Slice.join (-37037)
        GN036P017S00.range300_3
        GN036P017S00.range300_4)
        (Slice.join (-36961)
        GN036P017S01.range300_5
        GN036P017S01.range300_6)))
        (Slice.join (-36817)
        (Slice.join (-36869)
        (Slice.join (-36897)
        GN036P017S01.range300_7
        GN036P017S01.range300_8)
        (Slice.join (-36841)
        GN036P017S01.range300_9
        GN036P017S02.range300_10))
        (Slice.join (-36769)
        (Slice.join (-36793)
        GN036P017S02.range300_11
        GN036P017S02.range300_12)
        (Slice.join (-36745)
        GN036P017S02.range300_13
        GN036P017S02.range300_14))))
        (Slice.join (-36529)
        (Slice.join (-36625)
        (Slice.join (-36673)
        (Slice.join (-36697)
        GN036P017S03.range300_15
        GN036P017S03.range300_16)
        (Slice.join (-36649)
        GN036P017S03.range300_17
        GN036P017S03.range300_18))
        (Slice.join (-36577)
        (Slice.join (-36601)
        GN036P017S03.range300_19
        GN036P017S04.range300_20)
        (Slice.join (-36553)
        GN036P017S04.range300_21
        GN036P017S04.range300_22)))
        (Slice.join (-36433)
        (Slice.join (-36481)
        (Slice.join (-36505)
        GN036P017S04.range300_23
        GN036P017S04.range300_24)
        (Slice.join (-36457)
        GN036P017S05.range300_25
        GN036P017S05.range300_26))
        (Slice.join (-36385)
        (Slice.join (-36409)
        GN036P017S05.range300_27
        GN036P017S05.range300_28)
        (Slice.join (-36361)
        GN036P017S05.range300_29
        GN036P017S06.range300_30)))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-36) 17 :=
    (Slice.join (-36713)
        (Slice.join (-36921)
        (Slice.join (-37049)
        GN036P017S06.range400_0
        (Slice.join (-36977)
        GN036P017S06.range400_1
        GN036P017S06.range400_2))
        (Slice.join (-36817)
        (Slice.join (-36869)
        GN036P017S06.range400_3
        GN036P017S06.range400_4)
        (Slice.join (-36765)
        GN036P017S07.range400_5
        GN036P017S07.range400_6)))
        (Slice.join (-36557)
        (Slice.join (-36661)
        GN036P017S07.range400_7
        (Slice.join (-36609)
        GN036P017S07.range400_8
        GN036P017S07.range400_9))
        (Slice.join (-36453)
        (Slice.join (-36505)
        GN036P017S08.range400_10
        GN036P017S08.range400_11)
        (Slice.join (-36401)
        GN036P017S08.range400_12
        GN036P017S08.range400_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN036P017Done
