import Discharge.ShapeCert.Income.GP011P064S00
import Discharge.ShapeCert.Income.GP011P064S01
import Discharge.ShapeCert.Income.GP011P064S02
import Discharge.ShapeCert.Income.GP011P064S03
import Discharge.ShapeCert.Income.GP011P064S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP011P064Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 11 64 :=
    GP011P064S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 64 :=
    (Slice.join 11291
        (Slice.join 11059
        (Slice.join 10899
        (Slice.join 10831
        GP011P064S00.range110_0
        GP011P064S00.range110_1)
        (Slice.join 10959
        GP011P064S00.range110_2
        (Slice.join 11011
        GP011P064S00.range110_3
        GP011P064S00.range110_4)))
        (Slice.join 11183
        (Slice.join 11103
        GP011P064S01.range110_5
        (Slice.join 11143
        GP011P064S01.range110_6
        GP011P064S01.range110_7))
        (Slice.join 11219
        GP011P064S01.range110_8
        (Slice.join 11255
        GP011P064S01.range110_9
        GP011P064S02.range110_10))))
        (Slice.join 11511
        (Slice.join 11399
        (Slice.join 11327
        GP011P064S02.range110_11
        (Slice.join 11363
        GP011P064S02.range110_12
        GP011P064S02.range110_13))
        (Slice.join 11435
        GP011P064S02.range110_14
        (Slice.join 11471
        GP011P064S03.range110_15
        GP011P064S03.range110_16)))
        (Slice.join 11647
        (Slice.join 11555
        GP011P064S03.range110_17
        (Slice.join 11599
        GP011P064S03.range110_18
        GP011P064S03.range110_19))
        (Slice.join 11699
        GP011P064S04.range110_20
        (Slice.join 11759
        GP011P064S04.range110_21
        GP011P064S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 11 64 :=
    GP011P064S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP011P064Done
