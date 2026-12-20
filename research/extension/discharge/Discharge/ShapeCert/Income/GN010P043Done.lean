import Discharge.ShapeCert.Income.GN010P043S00
import Discharge.ShapeCert.Income.GN010P043S01
import Discharge.ShapeCert.Income.GN010P043S02
import Discharge.ShapeCert.Income.GN010P043S03
import Discharge.ShapeCert.Income.GN010P043S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN010P043Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-10) 43 :=
    GN010P043S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-10) 43 :=
    (Slice.join (-10213)
        (Slice.join (-10445)
        (Slice.join (-10605)
        (Slice.join (-10673)
        GN010P043S00.range110_0
        GN010P043S00.range110_1)
        (Slice.join (-10545)
        GN010P043S00.range110_2
        (Slice.join (-10493)
        GN010P043S00.range110_3
        GN010P043S00.range110_4)))
        (Slice.join (-10321)
        (Slice.join (-10401)
        GN010P043S01.range110_5
        (Slice.join (-10361)
        GN010P043S01.range110_6
        GN010P043S01.range110_7))
        (Slice.join (-10285)
        GN010P043S01.range110_8
        (Slice.join (-10249)
        GN010P043S01.range110_9
        GN010P043S02.range110_10))))
        (Slice.join (-9993)
        (Slice.join (-10105)
        (Slice.join (-10177)
        GN010P043S02.range110_11
        (Slice.join (-10141)
        GN010P043S02.range110_12
        GN010P043S02.range110_13))
        (Slice.join (-10069)
        GN010P043S02.range110_14
        (Slice.join (-10033)
        GN010P043S03.range110_15
        GN010P043S03.range110_16)))
        (Slice.join (-9857)
        (Slice.join (-9949)
        GN010P043S03.range110_17
        (Slice.join (-9905)
        GN010P043S03.range110_18
        GN010P043S03.range110_19))
        (Slice.join (-9805)
        GN010P043S04.range110_20
        (Slice.join (-9745)
        GN010P043S04.range110_21
        GN010P043S04.range110_22)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN010P043Done
