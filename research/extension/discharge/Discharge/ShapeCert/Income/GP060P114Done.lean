import Discharge.ShapeCert.Income.GP060P114S00
import Discharge.ShapeCert.Income.GP060P114S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP060P114Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 60 114 :=
    GP060P114S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 60 114 :=
    (Slice.join 61407
        (Slice.join 61167
        (Slice.join 61047
        GP060P114S00.range120_0
        GP060P114S00.range120_1)
        (Slice.join 61287
        GP060P114S00.range120_2
        GP060P114S00.range120_3))
        (Slice.join 61647
        (Slice.join 61527
        GP060P114S00.range120_4
        GP060P114S01.range120_5)
        (Slice.join 61783
        GP060P114S01.range120_6
        (Slice.join 61943
        GP060P114S01.range120_7
        GP060P114S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 60 114 :=
    GP060P114S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP060P114Done
