import Discharge.ShapeCert.Income.GP052P107S00
import Discharge.ShapeCert.Income.GP052P107S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP052P107Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 52 107 :=
    GP052P107S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 52 107 :=
    (Slice.join 53391
        (Slice.join 53135
        (Slice.join 52967
        GP052P107S00.range120_0
        GP052P107S00.range120_1)
        (Slice.join 53271
        GP052P107S00.range120_2
        GP052P107S00.range120_3))
        (Slice.join 53631
        (Slice.join 53511
        GP052P107S00.range120_4
        GP052P107S01.range120_5)
        (Slice.join 53751
        GP052P107S01.range120_6
        GP052P107S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 52 107 :=
    GP052P107S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP052P107Done
