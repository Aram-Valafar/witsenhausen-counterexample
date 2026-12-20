import Discharge.ShapeCert.Income.GP042P096S00
import Discharge.ShapeCert.Income.GP042P096S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP042P096Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 42 96 :=
    GP042P096S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 42 96 :=
    (Slice.join 42975
        (Slice.join 42735
        (Slice.join 42615
        GP042P096S00.range120_0
        GP042P096S00.range120_1)
        (Slice.join 42855
        GP042P096S00.range120_2
        GP042P096S00.range120_3))
        (Slice.join 43215
        (Slice.join 43095
        GP042P096S00.range120_4
        GP042P096S01.range120_5)
        (Slice.join 43351
        GP042P096S01.range120_6
        (Slice.join 43511
        GP042P096S01.range120_7
        GP042P096S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 42 96 :=
    GP042P096S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP042P096Done
