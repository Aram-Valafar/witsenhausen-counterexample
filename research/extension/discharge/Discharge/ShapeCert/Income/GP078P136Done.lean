import Discharge.ShapeCert.Income.GP078P136S00

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P136Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 78 136 :=
    GP078P136S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 78 136 :=
    GP078P136S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 78 136 :=
    (Slice.join 80119
        (Slice.join 79767
        GP078P136S00.range320_0
        (Slice.join 79967
        GP078P136S00.range320_1
        GP078P136S00.range320_2))
        (Slice.join 80247
        GP078P136S00.range320_3
        (Slice.join 80367
        GP078P136S00.range320_4
        GP078P136S00.range320_5)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 78 136 :=
    GP078P136S00.range420_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP078P136Done
