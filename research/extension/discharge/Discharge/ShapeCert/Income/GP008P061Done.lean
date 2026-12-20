import Discharge.ShapeCert.Income.GP008P061S00
import Discharge.ShapeCert.Income.GP008P061S01
import Discharge.ShapeCert.Income.GP008P061S02
import Discharge.ShapeCert.Income.GP008P061S03
import Discharge.ShapeCert.Income.GP008P061S04

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P061Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 8 61 :=
    GP008P061S00.range010_0

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 61 :=
    (Slice.join 8219
        (Slice.join 7987
        (Slice.join 7827
        (Slice.join 7759
        GP008P061S00.range110_0
        GP008P061S00.range110_1)
        (Slice.join 7887
        GP008P061S00.range110_2
        (Slice.join 7939
        GP008P061S00.range110_3
        GP008P061S00.range110_4)))
        (Slice.join 8111
        (Slice.join 8031
        GP008P061S01.range110_5
        (Slice.join 8071
        GP008P061S01.range110_6
        GP008P061S01.range110_7))
        (Slice.join 8147
        GP008P061S01.range110_8
        (Slice.join 8183
        GP008P061S01.range110_9
        GP008P061S02.range110_10))))
        (Slice.join 8439
        (Slice.join 8327
        (Slice.join 8255
        GP008P061S02.range110_11
        (Slice.join 8291
        GP008P061S02.range110_12
        GP008P061S02.range110_13))
        (Slice.join 8363
        GP008P061S02.range110_14
        (Slice.join 8399
        GP008P061S03.range110_15
        GP008P061S03.range110_16)))
        (Slice.join 8575
        (Slice.join 8483
        GP008P061S03.range110_17
        (Slice.join 8527
        GP008P061S03.range110_18
        GP008P061S03.range110_19))
        (Slice.join 8627
        GP008P061S04.range110_20
        (Slice.join 8687
        GP008P061S04.range110_21
        GP008P061S04.range110_22)))))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 8 61 :=
    GP008P061S04.range210_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P061Done
