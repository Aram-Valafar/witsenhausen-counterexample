import Discharge.ShapeCert.Income.GP062P117S00
import Discharge.ShapeCert.Income.GP062P117S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP062P117Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 62 117 :=
    GP062P117S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 62 117 :=
    (Slice.join 63631
        (Slice.join 63375
        (Slice.join 63207
        GP062P117S00.range120_0
        GP062P117S00.range120_1)
        (Slice.join 63511
        GP062P117S00.range120_2
        GP062P117S00.range120_3))
        (Slice.join 63871
        (Slice.join 63751
        GP062P117S00.range120_4
        GP062P117S01.range120_5)
        (Slice.join 63991
        GP062P117S01.range120_6
        GP062P117S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 62 117 :=
    GP062P117S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP062P117Done
