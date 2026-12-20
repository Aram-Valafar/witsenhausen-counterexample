import Discharge.ShapeCert.Income.GP046P100S00
import Discharge.ShapeCert.Income.GP046P100S01

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP046P100Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 46 100 :=
    GP046P100S00.range020_0

theorem paid120 : Done (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 100 :=
    (Slice.join 47071
        (Slice.join 46831
        (Slice.join 46711
        GP046P100S00.range120_0
        GP046P100S00.range120_1)
        (Slice.join 46951
        GP046P100S00.range120_2
        GP046P100S00.range120_3))
        (Slice.join 47311
        (Slice.join 47191
        GP046P100S00.range120_4
        GP046P100S01.range120_5)
        (Slice.join 47447
        GP046P100S01.range120_6
        (Slice.join 47607
        GP046P100S01.range120_7
        GP046P100S01.range120_8))))

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 46 100 :=
    GP046P100S01.range220_0

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP046P100Done
