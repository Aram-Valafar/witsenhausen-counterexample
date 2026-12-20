import Discharge.ShapeCert.Income.GP077P133S00
import Discharge.ShapeCert.Income.GP077P133S01
import Discharge.ShapeCert.Income.GP077P133S02
import Discharge.ShapeCert.Income.GP077P133S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP077P133Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 77 133 :=
    GP077P133S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 77 133 :=
    GP077P133S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 77 133 :=
    (Slice.join 78815
        (Slice.join 78575
        (Slice.join 78455
        GP077P133S00.range320_0
        GP077P133S00.range320_1)
        (Slice.join 78695
        GP077P133S00.range320_2
        GP077P133S00.range320_3))
        (Slice.join 79055
        (Slice.join 78935
        GP077P133S00.range320_4
        GP077P133S01.range320_5)
        (Slice.join 79175
        GP077P133S01.range320_6
        (Slice.join 79295
        GP077P133S01.range320_7
        GP077P133S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 133 :=
    (Slice.join 78815
        (Slice.join 78575
        (Slice.join 78455
        GP077P133S01.range420_0
        GP077P133S01.range420_1)
        (Slice.join 78695
        GP077P133S02.range420_2
        GP077P133S02.range420_3))
        (Slice.join 79055
        (Slice.join 78935
        GP077P133S02.range420_4
        GP077P133S02.range420_5)
        (Slice.join 79175
        GP077P133S02.range420_6
        (Slice.join 79295
        GP077P133S03.range420_7
        GP077P133S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 77 133 :=
    (Slice.join 79357
        GP077P133S03.range520_0
        GP077P133S03.range520_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP077P133Done
