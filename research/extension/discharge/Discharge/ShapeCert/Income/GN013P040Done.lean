import Discharge.ShapeCert.Income.GN013P040S00
import Discharge.ShapeCert.Income.GN013P040S01
import Discharge.ShapeCert.Income.GN013P040S02
import Discharge.ShapeCert.Income.GN013P040S03
import Discharge.ShapeCert.Income.GN013P040S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-13) 40 :=
    GN013P040S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 :=
    (Slice.join (-13005)
        (Slice.join (-13125)
        GN013P040S00.range110_0
        (Slice.join (-13065)
        GN013P040S00.range110_1
        GN013P040S00.range110_2))
        (Slice.join (-12885)
        (Slice.join (-12945)
        GN013P040S00.range110_3
        GN013P040S00.range110_4)
        (Slice.join (-12825)
        GN013P040S01.range110_5
        GN013P040S01.range110_6)))

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-13) 40 :=
    GN013P040S01.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 :=
    (Slice.join (-13289)
        (Slice.join (-13445)
        (Slice.join (-13585)
        (Slice.join (-13657)
        GN013P040S01.range300_0
        GN013P040S01.range300_1)
        (Slice.join (-13529)
        GN013P040S01.range300_2
        (Slice.join (-13485)
        GN013P040S01.range300_3
        GN013P040S02.range300_4)))
        (Slice.join (-13377)
        (Slice.join (-13409)
        GN013P040S02.range300_5
        GN013P040S02.range300_6)
        (Slice.join (-13345)
        GN013P040S02.range300_7
        (Slice.join (-13317)
        GN013P040S02.range300_8
        GN013P040S03.range300_9))))
        (Slice.join (-13141)
        (Slice.join (-13233)
        (Slice.join (-13261)
        GN013P040S03.range300_10
        GN013P040S03.range300_11)
        (Slice.join (-13205)
        GN013P040S03.range300_12
        (Slice.join (-13173)
        GN013P040S03.range300_13
        GN013P040S04.range300_14)))
        (Slice.join (-13065)
        (Slice.join (-13105)
        GN013P040S04.range300_15
        GN013P040S04.range300_16)
        (Slice.join (-13017)
        GN013P040S04.range300_17
        (Slice.join (-12961)
        GN013P040S04.range300_18
        GN013P040S04.range300_19)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040Done
