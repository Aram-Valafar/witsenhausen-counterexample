import Discharge.ShapeCert.Income.GP076P130S00
import Discharge.ShapeCert.Income.GP076P130S01
import Discharge.ShapeCert.Income.GP076P130S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP076P130Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 76 130 :=
    GP076P130S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 76 130 :=
    GP076P130S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 76 130 :=
    (Slice.join 77791
        (Slice.join 77551
        (Slice.join 77431
        GP076P130S00.range320_0
        GP076P130S00.range320_1)
        (Slice.join 77671
        GP076P130S00.range320_2
        GP076P130S00.range320_3))
        (Slice.join 78071
        (Slice.join 77919
        GP076P130S00.range320_4
        GP076P130S01.range320_5)
        (Slice.join 78263
        GP076P130S01.range320_6
        GP076P130S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 76 130 :=
    (Slice.join 77607
        (Slice.join 77447
        GP076P130S01.range420_0
        GP076P130S01.range420_1)
        (Slice.join 77831
        GP076P130S01.range420_2
        GP076P130S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP076P130Done
