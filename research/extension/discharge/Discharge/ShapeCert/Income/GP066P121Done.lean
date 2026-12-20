import Discharge.ShapeCert.Income.GP066P121S00
import Discharge.ShapeCert.Income.GP066P121S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P121Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 66 121 :=
    GP066P121S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 66 121 :=
    (Slice.join 67303
        GP066P121S00.range120_0
        (Slice.join 67487
        GP066P121S00.range120_1
        GP066P121S00.range120_2))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 66 121 :=
    GP066P121S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 121 :=
    (Slice.join 67679
        (Slice.join 67439
        (Slice.join 67319
        GP066P121S00.range320_0
        GP066P121S00.range320_1)
        (Slice.join 67559
        GP066P121S01.range320_2
        GP066P121S01.range320_3))
        (Slice.join 67919
        (Slice.join 67799
        GP066P121S01.range320_4
        GP066P121S01.range320_5)
        (Slice.join 68039
        GP066P121S01.range320_6
        GP066P121S01.range320_7)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P121Done
