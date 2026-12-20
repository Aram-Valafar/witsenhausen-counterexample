import Discharge.ShapeCert.Income.GP023P077S00
import Discharge.ShapeCert.Income.GP023P077S01
import Discharge.ShapeCert.Income.GP023P077S02
import Discharge.ShapeCert.Income.GP023P077S03
import Discharge.ShapeCert.Income.GP023P077S04
import Discharge.ShapeCert.Income.GP023P077S05
import Discharge.ShapeCert.Income.GP023P077S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP023P077Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 23 77 :=
    GP023P077S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 77 :=
    (Slice.join 23739
        (Slice.join 23515
        (Slice.join 23319
        (Slice.join 23219
        GP023P077S00.range310_0
        GP023P077S00.range310_1)
        (Slice.join 23395
        GP023P077S00.range310_2
        (Slice.join 23459
        GP023P077S00.range310_3
        GP023P077S00.range310_4)))
        (Slice.join 23615
        (Slice.join 23567
        GP023P077S01.range310_5
        GP023P077S01.range310_6)
        (Slice.join 23659
        GP023P077S01.range310_7
        (Slice.join 23699
        GP023P077S01.range310_8
        GP023P077S01.range310_9))))
        (Slice.join 23907
        (Slice.join 23811
        (Slice.join 23775
        GP023P077S02.range310_10
        GP023P077S02.range310_11)
        (Slice.join 23843
        GP023P077S02.range310_12
        (Slice.join 23875
        GP023P077S02.range310_13
        GP023P077S02.range310_14)))
        (Slice.join 23995
        (Slice.join 23939
        GP023P077S03.range310_15
        (Slice.join 23967
        GP023P077S03.range310_16
        GP023P077S03.range310_17))
        (Slice.join 24023
        GP023P077S03.range310_18
        (Slice.join 24051
        GP023P077S03.range310_19
        GP023P077S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 23 77 :=
    (Slice.join 23823
        (Slice.join 23651
        (Slice.join 23471
        GP023P077S04.range410_0
        (Slice.join 23571
        GP023P077S04.range410_1
        GP023P077S04.range410_2))
        (Slice.join 23715
        GP023P077S04.range410_3
        (Slice.join 23771
        GP023P077S04.range410_4
        GP023P077S05.range410_5)))
        (Slice.join 23955
        (Slice.join 23871
        GP023P077S05.range410_6
        (Slice.join 23915
        GP023P077S05.range410_7
        GP023P077S05.range410_8))
        (Slice.join 23995
        GP023P077S05.range410_9
        (Slice.join 24031
        GP023P077S06.range410_10
        GP023P077S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP023P077Done
