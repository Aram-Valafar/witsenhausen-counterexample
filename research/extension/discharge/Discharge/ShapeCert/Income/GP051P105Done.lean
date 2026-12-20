import Discharge.ShapeCert.Income.GP051P105S00
import Discharge.ShapeCert.Income.GP051P105S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP051P105Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 51 105 :=
    GP051P105S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 51 105 :=
    (Slice.join 52191
        (Slice.join 51951
        (Slice.join 51831
        GP051P105S00.range120_0
        GP051P105S00.range120_1)
        (Slice.join 52071
        GP051P105S00.range120_2
        GP051P105S00.range120_3))
        (Slice.join 52431
        (Slice.join 52311
        GP051P105S00.range120_4
        GP051P105S01.range120_5)
        (Slice.join 52567
        GP051P105S01.range120_6
        (Slice.join 52727
        GP051P105S01.range120_7
        GP051P105S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 51 105 :=
    GP051P105S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP051P105Done
