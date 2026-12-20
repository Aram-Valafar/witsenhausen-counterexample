import Discharge.ShapeCert.Income.GP084P141S00
import Discharge.ShapeCert.Income.GP084P141S01
import Discharge.ShapeCert.Income.GP084P141S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP084P141Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 84 141 :=
    GP084P141S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 84 141 :=
    GP084P141S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 84 141 :=
    GP084P141S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 84 141 :=
    GP084P141S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 84 141 :=
    (Slice.join 85983
        (Slice.join 85743
        (Slice.join 85623
        GP084P141S00.range320_0
        GP084P141S00.range320_1)
        (Slice.join 85863
        GP084P141S00.range320_2
        GP084P141S00.range320_3))
        (Slice.join 86223
        (Slice.join 86103
        GP084P141S01.range320_4
        GP084P141S01.range320_5)
        (Slice.join 86343
        GP084P141S01.range320_6
        (Slice.join 86463
        GP084P141S01.range320_7
        GP084P141S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 84 141 :=
    (Slice.join 86135
        (Slice.join 85935
        GP084P141S01.range420_0
        GP084P141S02.range420_1)
        (Slice.join 86287
        GP084P141S02.range420_2
        (Slice.join 86415
        GP084P141S02.range420_3
        GP084P141S02.range420_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP084P141Done
