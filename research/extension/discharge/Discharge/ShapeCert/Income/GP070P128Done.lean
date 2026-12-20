import Discharge.ShapeCert.Income.GP070P128S00

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP070P128Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 70 128 :=
    GP070P128S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 70 128 :=
    GP070P128S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 70 128 :=
    (Slice.join 71927
        (Slice.join 71575
        GP070P128S00.range320_0
        (Slice.join 71775
        GP070P128S00.range320_1
        GP070P128S00.range320_2))
        (Slice.join 72055
        GP070P128S00.range320_3
        (Slice.join 72175
        GP070P128S00.range320_4
        GP070P128S00.range320_5)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 70 128 :=
    GP070P128S00.range420_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP070P128Done
