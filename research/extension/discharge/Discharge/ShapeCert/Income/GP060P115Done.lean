import Discharge.ShapeCert.Income.GP060P115S00
import Discharge.ShapeCert.Income.GP060P115S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP060P115Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 60 115 :=
    GP060P115S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 60 115 :=
    (Slice.join 61583
        (Slice.join 61327
        (Slice.join 61159
        GP060P115S00.range120_0
        GP060P115S00.range120_1)
        (Slice.join 61463
        GP060P115S00.range120_2
        GP060P115S00.range120_3))
        (Slice.join 61823
        (Slice.join 61703
        GP060P115S00.range120_4
        GP060P115S01.range120_5)
        (Slice.join 61943
        GP060P115S01.range120_6
        GP060P115S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 60 115 :=
    GP060P115S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP060P115Done
