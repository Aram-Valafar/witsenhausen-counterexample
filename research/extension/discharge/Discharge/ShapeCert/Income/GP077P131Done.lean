import Discharge.ShapeCert.Income.GP077P131S00
import Discharge.ShapeCert.Income.GP077P131S01
import Discharge.ShapeCert.Income.GP077P131S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP077P131Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 77 131 :=
    GP077P131S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 77 131 :=
    GP077P131S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 77 131 :=
    (Slice.join 78815
        (Slice.join 78575
        (Slice.join 78455
        GP077P131S00.range320_0
        GP077P131S00.range320_1)
        (Slice.join 78695
        GP077P131S00.range320_2
        GP077P131S00.range320_3))
        (Slice.join 79095
        (Slice.join 78943
        GP077P131S00.range320_4
        GP077P131S01.range320_5)
        (Slice.join 79287
        GP077P131S01.range320_6
        GP077P131S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 131 :=
    (Slice.join 78631
        (Slice.join 78471
        GP077P131S01.range420_0
        GP077P131S01.range420_1)
        (Slice.join 78855
        GP077P131S01.range420_2
        GP077P131S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP077P131Done
