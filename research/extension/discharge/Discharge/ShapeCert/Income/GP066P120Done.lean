import Discharge.ShapeCert.Income.GP066P120S00
import Discharge.ShapeCert.Income.GP066P120S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P120Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 66 120 :=
    GP066P120S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 66 120 :=
    (Slice.join 67311
        (Slice.join 67191
        GP066P120S00.range120_0
        GP066P120S00.range120_1)
        (Slice.join 67431
        GP066P120S00.range120_2
        (Slice.join 67551
        GP066P120S00.range120_3
        GP066P120S00.range120_4)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 66 120 :=
    GP066P120S00.range220_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 120 :=
    (Slice.join 67583
        (Slice.join 67391
        GP066P120S01.range320_0
        GP066P120S01.range320_1)
        (Slice.join 67775
        GP066P120S01.range320_2
        (Slice.join 67967
        GP066P120S01.range320_3
        GP066P120S01.range320_4)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P120Done
