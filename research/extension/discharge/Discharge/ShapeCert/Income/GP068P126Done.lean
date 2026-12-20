import Discharge.ShapeCert.Income.GP068P126S00

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P126Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 68 126 :=
    GP068P126S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 68 126 :=
    GP068P126S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 68 126 :=
    (Slice.join 69879
        (Slice.join 69527
        GP068P126S00.range320_0
        (Slice.join 69727
        GP068P126S00.range320_1
        GP068P126S00.range320_2))
        (Slice.join 70007
        GP068P126S00.range320_3
        (Slice.join 70127
        GP068P126S00.range320_4
        GP068P126S00.range320_5)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 68 126 :=
    GP068P126S00.range420_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP068P126Done
