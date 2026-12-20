import Discharge.ShapeCert.Income.GP055P110S00
import Discharge.ShapeCert.Income.GP055P110S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP055P110Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 55 110 :=
    GP055P110S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 55 110 :=
    (Slice.join 56463
        (Slice.join 56207
        (Slice.join 56039
        GP055P110S00.range120_0
        GP055P110S00.range120_1)
        (Slice.join 56343
        GP055P110S00.range120_2
        GP055P110S00.range120_3))
        (Slice.join 56703
        (Slice.join 56583
        GP055P110S00.range120_4
        GP055P110S01.range120_5)
        (Slice.join 56823
        GP055P110S01.range120_6
        GP055P110S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 55 110 :=
    GP055P110S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP055P110Done
