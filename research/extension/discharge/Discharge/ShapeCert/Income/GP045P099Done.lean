import Discharge.ShapeCert.Income.GP045P099S00
import Discharge.ShapeCert.Income.GP045P099S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP045P099Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 45 99 :=
    GP045P099S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 45 99 :=
    (Slice.join 46047
        (Slice.join 45807
        (Slice.join 45687
        GP045P099S00.range120_0
        GP045P099S00.range120_1)
        (Slice.join 45927
        GP045P099S00.range120_2
        GP045P099S00.range120_3))
        (Slice.join 46287
        (Slice.join 46167
        GP045P099S00.range120_4
        GP045P099S01.range120_5)
        (Slice.join 46423
        GP045P099S01.range120_6
        (Slice.join 46583
        GP045P099S01.range120_7
        GP045P099S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 45 99 :=
    GP045P099S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP045P099Done
