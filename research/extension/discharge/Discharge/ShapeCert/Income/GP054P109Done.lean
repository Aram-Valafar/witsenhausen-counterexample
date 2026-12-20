import Discharge.ShapeCert.Income.GP054P109S00
import Discharge.ShapeCert.Income.GP054P109S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP054P109Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 54 109 :=
    GP054P109S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 54 109 :=
    (Slice.join 55439
        (Slice.join 55183
        (Slice.join 55015
        GP054P109S00.range120_0
        GP054P109S00.range120_1)
        (Slice.join 55319
        GP054P109S00.range120_2
        GP054P109S00.range120_3))
        (Slice.join 55679
        (Slice.join 55559
        GP054P109S00.range120_4
        GP054P109S01.range120_5)
        (Slice.join 55799
        GP054P109S01.range120_6
        GP054P109S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 54 109 :=
    GP054P109S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP054P109Done
