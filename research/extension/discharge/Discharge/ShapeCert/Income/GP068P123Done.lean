import Discharge.ShapeCert.Income.GP068P123S00
import Discharge.ShapeCert.Income.GP068P123S01
import Discharge.ShapeCert.Income.GP068P123S02
import Discharge.ShapeCert.Income.GP068P123S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P123Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 68 123 :=
    GP068P123S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 68 123 :=
    GP068P123S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 68 123 :=
    (Slice.join 69599
        (Slice.join 69359
        (Slice.join 69239
        GP068P123S00.range320_0
        GP068P123S00.range320_1)
        (Slice.join 69479
        GP068P123S00.range320_2
        GP068P123S00.range320_3))
        (Slice.join 69839
        (Slice.join 69719
        GP068P123S00.range320_4
        GP068P123S01.range320_5)
        (Slice.join 69959
        GP068P123S01.range320_6
        (Slice.join 70079
        GP068P123S01.range320_7
        GP068P123S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 123 :=
    (Slice.join 69599
        (Slice.join 69359
        (Slice.join 69239
        GP068P123S01.range420_0
        GP068P123S01.range420_1)
        (Slice.join 69479
        GP068P123S02.range420_2
        GP068P123S02.range420_3))
        (Slice.join 69839
        (Slice.join 69719
        GP068P123S02.range420_4
        GP068P123S02.range420_5)
        (Slice.join 69959
        GP068P123S02.range420_6
        (Slice.join 70079
        GP068P123S03.range420_7
        GP068P123S03.range420_8))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P123Done
