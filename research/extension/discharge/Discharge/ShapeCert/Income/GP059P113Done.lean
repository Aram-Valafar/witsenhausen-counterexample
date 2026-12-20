import Discharge.ShapeCert.Income.GP059P113S00
import Discharge.ShapeCert.Income.GP059P113S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP059P113Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 59 113 :=
    GP059P113S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 59 113 :=
    (Slice.join 60383
        (Slice.join 60143
        (Slice.join 60023
        GP059P113S00.range120_0
        GP059P113S00.range120_1)
        (Slice.join 60263
        GP059P113S00.range120_2
        GP059P113S00.range120_3))
        (Slice.join 60623
        (Slice.join 60503
        GP059P113S00.range120_4
        GP059P113S01.range120_5)
        (Slice.join 60759
        GP059P113S01.range120_6
        (Slice.join 60919
        GP059P113S01.range120_7
        GP059P113S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 59 113 :=
    GP059P113S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP059P113Done
