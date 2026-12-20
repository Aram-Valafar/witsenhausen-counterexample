import Discharge.ShapeCert.Income.GP066P122S00
import Discharge.ShapeCert.Income.GP066P122S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P122Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 66 122 :=
    GP066P122S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 66 122 :=
    GP066P122S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 122 :=
    (Slice.join 67679
        (Slice.join 67439
        (Slice.join 67319
        GP066P122S00.range320_0
        GP066P122S00.range320_1)
        (Slice.join 67559
        GP066P122S00.range320_2
        GP066P122S00.range320_3))
        (Slice.join 67919
        (Slice.join 67799
        GP066P122S00.range320_4
        GP066P122S01.range320_5)
        (Slice.join 68039
        GP066P122S01.range320_6
        GP066P122S01.range320_7)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P122Done
