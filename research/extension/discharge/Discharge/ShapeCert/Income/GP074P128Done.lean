import Discharge.ShapeCert.Income.GP074P128S00
import Discharge.ShapeCert.Income.GP074P128S01
import Discharge.ShapeCert.Income.GP074P128S02

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P128Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 128 :=
    GP074P128S00.range020_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 128 :=
    GP074P128S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 128 :=
    (Slice.join 75743
        (Slice.join 75503
        (Slice.join 75383
        GP074P128S00.range320_0
        GP074P128S00.range320_1)
        (Slice.join 75623
        GP074P128S00.range320_2
        GP074P128S00.range320_3))
        (Slice.join 76023
        (Slice.join 75871
        GP074P128S00.range320_4
        GP074P128S01.range320_5)
        (Slice.join 76215
        GP074P128S01.range320_6
        GP074P128S01.range320_7)))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 74 128 :=
    (Slice.join 75559
        (Slice.join 75399
        GP074P128S01.range420_0
        GP074P128S01.range420_1)
        (Slice.join 75783
        GP074P128S01.range420_2
        GP074P128S02.range420_3))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P128Done
