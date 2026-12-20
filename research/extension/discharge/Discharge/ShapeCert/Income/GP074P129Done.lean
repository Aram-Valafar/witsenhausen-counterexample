import Discharge.ShapeCert.Income.GP074P129S00
import Discharge.ShapeCert.Income.GP074P129S01
import Discharge.ShapeCert.Income.GP074P129S02
import Discharge.ShapeCert.Income.GP074P129S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P129Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 129 :=
    GP074P129S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 129 :=
    GP074P129S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 129 :=
    (Slice.join 75743
        (Slice.join 75503
        (Slice.join 75383
        GP074P129S00.range320_0
        GP074P129S00.range320_1)
        (Slice.join 75623
        GP074P129S00.range320_2
        GP074P129S00.range320_3))
        (Slice.join 75983
        (Slice.join 75863
        GP074P129S00.range320_4
        GP074P129S01.range320_5)
        (Slice.join 76103
        GP074P129S01.range320_6
        (Slice.join 76223
        GP074P129S01.range320_7
        GP074P129S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 74 129 :=
    (Slice.join 75743
        (Slice.join 75503
        (Slice.join 75383
        GP074P129S01.range420_0
        GP074P129S01.range420_1)
        (Slice.join 75623
        GP074P129S02.range420_2
        GP074P129S02.range420_3))
        (Slice.join 75983
        (Slice.join 75863
        GP074P129S02.range420_4
        GP074P129S02.range420_5)
        (Slice.join 76103
        GP074P129S02.range420_6
        (Slice.join 76223
        GP074P129S03.range420_7
        GP074P129S03.range420_8))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P129Done
