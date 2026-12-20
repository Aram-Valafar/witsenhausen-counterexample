import Discharge.ShapeCert.Income.GP048P103S00
import Discharge.ShapeCert.Income.GP048P103S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP048P103Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 48 103 :=
    GP048P103S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 48 103 :=
    (Slice.join 49295
        (Slice.join 49039
        (Slice.join 48871
        GP048P103S00.range120_0
        GP048P103S00.range120_1)
        (Slice.join 49175
        GP048P103S00.range120_2
        GP048P103S00.range120_3))
        (Slice.join 49535
        (Slice.join 49415
        GP048P103S00.range120_4
        GP048P103S01.range120_5)
        (Slice.join 49655
        GP048P103S01.range120_6
        GP048P103S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 48 103 :=
    GP048P103S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP048P103Done
