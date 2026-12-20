import Discharge.ShapeCert.Income.GP067P121S00
import Discharge.ShapeCert.Income.GP067P121S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP067P121Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 67 121 :=
    GP067P121S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 67 121 :=
    GP067P121S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 67 121 :=
    (Slice.join 68575
        (Slice.join 68335
        (Slice.join 68215
        GP067P121S00.range320_0
        GP067P121S00.range320_1)
        (Slice.join 68455
        GP067P121S00.range320_2
        GP067P121S00.range320_3))
        (Slice.join 68855
        (Slice.join 68703
        GP067P121S00.range320_4
        GP067P121S01.range320_5)
        (Slice.join 69047
        GP067P121S01.range320_6
        GP067P121S01.range320_7)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP067P121Done
