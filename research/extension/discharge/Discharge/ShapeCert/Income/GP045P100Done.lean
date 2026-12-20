import Discharge.ShapeCert.Income.GP045P100S00
import Discharge.ShapeCert.Income.GP045P100S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP045P100Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 45 100 :=
    GP045P100S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 45 100 :=
    (Slice.join 46223
        (Slice.join 45967
        (Slice.join 45799
        GP045P100S00.range120_0
        GP045P100S00.range120_1)
        (Slice.join 46103
        GP045P100S00.range120_2
        GP045P100S00.range120_3))
        (Slice.join 46463
        (Slice.join 46343
        GP045P100S00.range120_4
        GP045P100S01.range120_5)
        (Slice.join 46583
        GP045P100S01.range120_6
        GP045P100S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 45 100 :=
    GP045P100S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP045P100Done
