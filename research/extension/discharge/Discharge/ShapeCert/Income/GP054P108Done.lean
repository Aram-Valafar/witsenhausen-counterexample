import Discharge.ShapeCert.Income.GP054P108S00
import Discharge.ShapeCert.Income.GP054P108S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP054P108Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 54 108 :=
    GP054P108S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 54 108 :=
    (Slice.join 55263
        (Slice.join 55023
        (Slice.join 54903
        GP054P108S00.range120_0
        GP054P108S00.range120_1)
        (Slice.join 55143
        GP054P108S00.range120_2
        GP054P108S00.range120_3))
        (Slice.join 55503
        (Slice.join 55383
        GP054P108S00.range120_4
        GP054P108S01.range120_5)
        (Slice.join 55639
        GP054P108S01.range120_6
        (Slice.join 55799
        GP054P108S01.range120_7
        GP054P108S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 54 108 :=
    GP054P108S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP054P108Done
