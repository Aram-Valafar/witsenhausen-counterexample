import Discharge.ShapeCert.Income.GP066P124S00

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P124Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 66 124 :=
    GP066P124S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 66 124 :=
    GP066P124S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 124 :=
    (Slice.join 67711
        (Slice.join 67519
        GP066P124S00.range320_0
        GP066P124S00.range320_1)
        (Slice.join 67863
        GP066P124S00.range320_2
        (Slice.join 67991
        GP066P124S00.range320_3
        GP066P124S00.range320_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P124Done
