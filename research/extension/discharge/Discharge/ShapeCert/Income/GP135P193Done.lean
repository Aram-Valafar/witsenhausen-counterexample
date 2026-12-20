import Discharge.ShapeCert.Income.GP135P193S00
import Discharge.ShapeCert.Income.GP135P193S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P193Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 193 :=
    GP135P193S00.range031_0

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 193 :=
    GP135P193S00.range041_0

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 193 :=
    GP135P193S00.range141_0

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 193 :=
    GP135P193S00.range231_0

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 193 :=
    GP135P193S00.range241_0

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 193 :=
    (Slice.join 138687
        GP135P193S00.range331_0
        GP135P193S00.range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 193 :=
    GP135P193S00.range341_0

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 193 :=
    (Slice.join 138687
        GP135P193S00.range430_0
        GP135P193S00.range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 135 193 :=
    (Slice.join 138207
        (Slice.join 137967
        GP135P193S00.range530_0
        GP135P193S00.range530_1)
        (Slice.join 138447
        GP135P193S01.range530_2
        (Slice.join 138687
        GP135P193S01.range530_3
        GP135P193S01.range530_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P193Done
