import Discharge.ShapeCert.Income.GP062P116S00
import Discharge.ShapeCert.Income.GP062P116S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP062P116Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 62 116 :=
    GP062P116S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 62 116 :=
    (Slice.join 63455
        (Slice.join 63215
        (Slice.join 63095
        GP062P116S00.range120_0
        GP062P116S00.range120_1)
        (Slice.join 63335
        GP062P116S00.range120_2
        GP062P116S00.range120_3))
        (Slice.join 63695
        (Slice.join 63575
        GP062P116S00.range120_4
        GP062P116S01.range120_5)
        (Slice.join 63831
        GP062P116S01.range120_6
        (Slice.join 63991
        GP062P116S01.range120_7
        GP062P116S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 62 116 :=
    GP062P116S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP062P116Done
