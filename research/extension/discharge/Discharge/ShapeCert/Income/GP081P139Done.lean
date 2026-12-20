import Discharge.ShapeCert.Income.GP081P139S00
import Discharge.ShapeCert.Income.GP081P139S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P139Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 81 139 :=
    GP081P139S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 81 139 :=
    GP081P139S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 81 139 :=
    GP081P139S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 81 139 :=
    GP081P139S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 81 139 :=
    (Slice.join 83191
        (Slice.join 82839
        GP081P139S00.range320_0
        (Slice.join 83039
        GP081P139S00.range320_1
        GP081P139S00.range320_2))
        (Slice.join 83319
        GP081P139S00.range320_3
        (Slice.join 83439
        GP081P139S01.range320_4
        GP081P139S01.range320_5)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 139 :=
    GP081P139S01.range420_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P139Done
