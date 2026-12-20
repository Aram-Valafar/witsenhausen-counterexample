import Discharge.ShapeCert.Income.GP061P116S00
import Discharge.ShapeCert.Income.GP061P116S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP061P116Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 61 116 :=
    GP061P116S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 61 116 :=
    (Slice.join 62607
        (Slice.join 62351
        (Slice.join 62183
        GP061P116S00.range120_0
        GP061P116S00.range120_1)
        (Slice.join 62487
        GP061P116S00.range120_2
        GP061P116S00.range120_3))
        (Slice.join 62847
        (Slice.join 62727
        GP061P116S00.range120_4
        GP061P116S01.range120_5)
        (Slice.join 62967
        GP061P116S01.range120_6
        GP061P116S01.range120_7)))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 61 116 :=
    GP061P116S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP061P116Done
