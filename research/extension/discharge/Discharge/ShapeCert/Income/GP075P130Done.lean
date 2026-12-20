import Discharge.ShapeCert.Income.GP075P130S00
import Discharge.ShapeCert.Income.GP075P130S01
import Discharge.ShapeCert.Income.GP075P130S02
import Discharge.ShapeCert.Income.GP075P130S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P130Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 130 :=
    GP075P130S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 130 :=
    GP075P130S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 75 130 :=
    (Slice.join 76767
        (Slice.join 76527
        (Slice.join 76407
        GP075P130S00.range320_0
        GP075P130S00.range320_1)
        (Slice.join 76647
        GP075P130S00.range320_2
        GP075P130S00.range320_3))
        (Slice.join 77007
        (Slice.join 76887
        GP075P130S00.range320_4
        GP075P130S01.range320_5)
        (Slice.join 77127
        GP075P130S01.range320_6
        (Slice.join 77247
        GP075P130S01.range320_7
        GP075P130S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 75 130 :=
    (Slice.join 76767
        (Slice.join 76527
        (Slice.join 76407
        GP075P130S01.range420_0
        GP075P130S01.range420_1)
        (Slice.join 76647
        GP075P130S02.range420_2
        GP075P130S02.range420_3))
        (Slice.join 77007
        (Slice.join 76887
        GP075P130S02.range420_4
        GP075P130S02.range420_5)
        (Slice.join 77127
        GP075P130S02.range420_6
        (Slice.join 77247
        GP075P130S03.range420_7
        GP075P130S03.range420_8))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P130Done
