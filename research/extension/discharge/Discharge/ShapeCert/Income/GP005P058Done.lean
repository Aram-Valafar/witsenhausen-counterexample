import Discharge.ShapeCert.Income.GP005P058S00
import Discharge.ShapeCert.Income.GP005P058S01
import Discharge.ShapeCert.Income.GP005P058S02
import Discharge.ShapeCert.Income.GP005P058S03
import Discharge.ShapeCert.Income.GP005P058S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP005P058Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 5 58 :=
    GP005P058S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 5 58 :=
    (Slice.join 5147
        (Slice.join 4915
        (Slice.join 4755
        (Slice.join 4687
        GP005P058S00.range110_0
        GP005P058S00.range110_1)
        (Slice.join 4815
        GP005P058S00.range110_2
        (Slice.join 4867
        GP005P058S00.range110_3
        GP005P058S00.range110_4)))
        (Slice.join 5039
        (Slice.join 4959
        GP005P058S01.range110_5
        (Slice.join 4999
        GP005P058S01.range110_6
        GP005P058S01.range110_7))
        (Slice.join 5075
        GP005P058S01.range110_8
        (Slice.join 5111
        GP005P058S01.range110_9
        GP005P058S02.range110_10))))
        (Slice.join 5367
        (Slice.join 5255
        (Slice.join 5183
        GP005P058S02.range110_11
        (Slice.join 5219
        GP005P058S02.range110_12
        GP005P058S02.range110_13))
        (Slice.join 5291
        GP005P058S02.range110_14
        (Slice.join 5327
        GP005P058S03.range110_15
        GP005P058S03.range110_16)))
        (Slice.join 5503
        (Slice.join 5411
        GP005P058S03.range110_17
        (Slice.join 5455
        GP005P058S03.range110_18
        GP005P058S03.range110_19))
        (Slice.join 5555
        GP005P058S04.range110_20
        (Slice.join 5615
        GP005P058S04.range110_21
        GP005P058S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 5 58 :=
    GP005P058S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP005P058Done
