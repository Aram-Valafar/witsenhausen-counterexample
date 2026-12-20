import Discharge.ShapeCert.Income.GP084P140S00
import Discharge.ShapeCert.Income.GP084P140S01
import Discharge.ShapeCert.Income.GP084P140S02
import Discharge.ShapeCert.Income.GP084P140S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP084P140Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 84 140 :=
    GP084P140S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 84 140 :=
    GP084P140S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 84 140 :=
    GP084P140S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 84 140 :=
    GP084P140S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 84 140 :=
    (Slice.join 85983
        (Slice.join 85743
        (Slice.join 85623
        GP084P140S00.range320_0
        GP084P140S00.range320_1)
        (Slice.join 85863
        GP084P140S00.range320_2
        GP084P140S00.range320_3))
        (Slice.join 86223
        (Slice.join 86103
        GP084P140S01.range320_4
        GP084P140S01.range320_5)
        (Slice.join 86343
        GP084P140S01.range320_6
        (Slice.join 86463
        GP084P140S01.range320_7
        GP084P140S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 84 140 :=
    (Slice.join 85983
        (Slice.join 85743
        (Slice.join 85623
        GP084P140S01.range420_0
        GP084P140S02.range420_1)
        (Slice.join 85863
        GP084P140S02.range420_2
        GP084P140S02.range420_3))
        (Slice.join 86223
        (Slice.join 86103
        GP084P140S02.range420_4
        GP084P140S02.range420_5)
        (Slice.join 86343
        GP084P140S03.range420_6
        (Slice.join 86463
        GP084P140S03.range420_7
        GP084P140S03.range420_8))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP084P140Done
