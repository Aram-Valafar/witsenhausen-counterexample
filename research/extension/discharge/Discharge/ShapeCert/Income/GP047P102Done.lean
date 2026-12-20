import Discharge.ShapeCert.Income.GP047P102S00
import Discharge.ShapeCert.Income.GP047P102S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP047P102Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 47 102 :=
    GP047P102S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 102 :=
    (Slice.join 48271
        (Slice.join 48015
        (Slice.join 47847
        GP047P102S00.range120_0
        GP047P102S00.range120_1)
        (Slice.join 48151
        GP047P102S00.range120_2
        GP047P102S00.range120_3))
        (Slice.join 48511
        (Slice.join 48391
        GP047P102S00.range120_4
        GP047P102S01.range120_5)
        (Slice.join 48631
        GP047P102S01.range120_6
        GP047P102S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 47 102 :=
    GP047P102S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP047P102Done
