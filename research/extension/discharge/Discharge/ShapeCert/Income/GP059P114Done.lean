import Discharge.ShapeCert.Income.GP059P114S00
import Discharge.ShapeCert.Income.GP059P114S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP059P114Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 59 114 :=
    GP059P114S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 59 114 :=
    (Slice.join 60559
        (Slice.join 60303
        (Slice.join 60135
        GP059P114S00.range120_0
        GP059P114S00.range120_1)
        (Slice.join 60439
        GP059P114S00.range120_2
        GP059P114S00.range120_3))
        (Slice.join 60799
        (Slice.join 60679
        GP059P114S00.range120_4
        GP059P114S01.range120_5)
        (Slice.join 60919
        GP059P114S01.range120_6
        GP059P114S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 59 114 :=
    GP059P114S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP059P114Done
