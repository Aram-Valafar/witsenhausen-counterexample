import Discharge.ShapeCert.Income.GP052P106S00
import Discharge.ShapeCert.Income.GP052P106S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP052P106Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 52 106 :=
    GP052P106S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 52 106 :=
    (Slice.join 53215
        (Slice.join 52975
        (Slice.join 52855
        GP052P106S00.range120_0
        GP052P106S00.range120_1)
        (Slice.join 53095
        GP052P106S00.range120_2
        GP052P106S00.range120_3))
        (Slice.join 53455
        (Slice.join 53335
        GP052P106S00.range120_4
        GP052P106S01.range120_5)
        (Slice.join 53591
        GP052P106S01.range120_6
        (Slice.join 53751
        GP052P106S01.range120_7
        GP052P106S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 52 106 :=
    GP052P106S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP052P106Done
