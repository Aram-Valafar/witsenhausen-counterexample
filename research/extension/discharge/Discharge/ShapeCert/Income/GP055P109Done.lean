import Discharge.ShapeCert.Income.GP055P109S00
import Discharge.ShapeCert.Income.GP055P109S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP055P109Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 55 109 :=
    GP055P109S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 55 109 :=
    (Slice.join 56287
        (Slice.join 56047
        (Slice.join 55927
        GP055P109S00.range120_0
        GP055P109S00.range120_1)
        (Slice.join 56167
        GP055P109S00.range120_2
        GP055P109S00.range120_3))
        (Slice.join 56527
        (Slice.join 56407
        GP055P109S00.range120_4
        GP055P109S01.range120_5)
        (Slice.join 56663
        GP055P109S01.range120_6
        (Slice.join 56823
        GP055P109S01.range120_7
        GP055P109S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 55 109 :=
    GP055P109S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP055P109Done
