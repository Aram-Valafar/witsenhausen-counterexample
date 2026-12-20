import Discharge.ShapeCert.Income.GP007P060S00
import Discharge.ShapeCert.Income.GP007P060S01
import Discharge.ShapeCert.Income.GP007P060S02
import Discharge.ShapeCert.Income.GP007P060S03
import Discharge.ShapeCert.Income.GP007P060S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP007P060Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 7 60 :=
    GP007P060S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 7 60 :=
    (Slice.join 7195
        (Slice.join 6963
        (Slice.join 6803
        (Slice.join 6735
        GP007P060S00.range110_0
        GP007P060S00.range110_1)
        (Slice.join 6863
        GP007P060S00.range110_2
        (Slice.join 6915
        GP007P060S00.range110_3
        GP007P060S00.range110_4)))
        (Slice.join 7087
        (Slice.join 7007
        GP007P060S01.range110_5
        (Slice.join 7047
        GP007P060S01.range110_6
        GP007P060S01.range110_7))
        (Slice.join 7123
        GP007P060S01.range110_8
        (Slice.join 7159
        GP007P060S01.range110_9
        GP007P060S02.range110_10))))
        (Slice.join 7415
        (Slice.join 7303
        (Slice.join 7231
        GP007P060S02.range110_11
        (Slice.join 7267
        GP007P060S02.range110_12
        GP007P060S02.range110_13))
        (Slice.join 7339
        GP007P060S02.range110_14
        (Slice.join 7375
        GP007P060S03.range110_15
        GP007P060S03.range110_16)))
        (Slice.join 7551
        (Slice.join 7459
        GP007P060S03.range110_17
        (Slice.join 7503
        GP007P060S03.range110_18
        GP007P060S03.range110_19))
        (Slice.join 7603
        GP007P060S04.range110_20
        (Slice.join 7663
        GP007P060S04.range110_21
        GP007P060S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 7 60 :=
    GP007P060S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP007P060Done
