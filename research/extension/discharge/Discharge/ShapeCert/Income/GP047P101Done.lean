import Discharge.ShapeCert.Income.GP047P101S00
import Discharge.ShapeCert.Income.GP047P101S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP047P101Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 47 101 :=
    GP047P101S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 101 :=
    (Slice.join 48095
        (Slice.join 47855
        (Slice.join 47735
        GP047P101S00.range120_0
        GP047P101S00.range120_1)
        (Slice.join 47975
        GP047P101S00.range120_2
        GP047P101S00.range120_3))
        (Slice.join 48335
        (Slice.join 48215
        GP047P101S00.range120_4
        GP047P101S01.range120_5)
        (Slice.join 48471
        GP047P101S01.range120_6
        (Slice.join 48631
        GP047P101S01.range120_7
        GP047P101S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 47 101 :=
    GP047P101S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP047P101Done
