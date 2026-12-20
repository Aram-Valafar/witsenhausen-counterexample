import Discharge.ShapeCert.Income.GP040P093S00
import Discharge.ShapeCert.Income.GP040P093S01
import Discharge.ShapeCert.Income.GP040P093S02
import Discharge.ShapeCert.Income.GP040P093S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 40 93 :=
    GP040P093S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 40 93 :=
    GP040P093S00.range120_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 40 93 :=
    GP040P093S00.range210_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 40 93 :=
    GP040P093S00.range220_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 40 93 :=
    (Slice.join 40671
        (Slice.join 40559
        (Slice.join 40503
        (Slice.join 40475
        GP040P093S00.range310_0
        GP040P093S00.range310_1)
        (Slice.join 40531
        GP040P093S00.range310_2
        GP040P093S00.range310_3))
        (Slice.join 40615
        (Slice.join 40587
        GP040P093S01.range310_4
        GP040P093S01.range310_5)
        (Slice.join 40643
        GP040P093S01.range310_6
        GP040P093S01.range310_7)))
        (Slice.join 40795
        (Slice.join 40731
        (Slice.join 40699
        GP040P093S01.range310_8
        GP040P093S02.range310_9)
        (Slice.join 40763
        GP040P093S02.range310_10
        GP040P093S02.range310_11))
        (Slice.join 40863
        (Slice.join 40827
        GP040P093S02.range310_12
        GP040P093S02.range310_13)
        (Slice.join 40899
        GP040P093S03.range310_14
        (Slice.join 40939
        GP040P093S03.range310_15
        GP040P093S03.range310_16)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP040P093Done
