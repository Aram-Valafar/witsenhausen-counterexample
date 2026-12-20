import Discharge.ShapeCert.Income.GP013P067S00
import Discharge.ShapeCert.Income.GP013P067S01
import Discharge.ShapeCert.Income.GP013P067S02
import Discharge.ShapeCert.Income.GP013P067S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P067Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 13 67 :=
    GP013P067S00.range010_0

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 13 67 :=
    GP013P067S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 67 :=
    (Slice.join 13519
        (Slice.join 13307
        (Slice.join 13127
        (Slice.join 13043
        GP013P067S00.range310_0
        GP013P067S00.range310_1)
        (Slice.join 13195
        GP013P067S00.range310_2
        (Slice.join 13255
        GP013P067S00.range310_3
        GP013P067S00.range310_4)))
        (Slice.join 13399
        (Slice.join 13355
        GP013P067S01.range310_5
        GP013P067S01.range310_6)
        (Slice.join 13443
        GP013P067S01.range310_7
        (Slice.join 13483
        GP013P067S01.range310_8
        GP013P067S01.range310_9))))
        (Slice.join 13687
        (Slice.join 13591
        (Slice.join 13555
        GP013P067S02.range310_10
        GP013P067S02.range310_11)
        (Slice.join 13623
        GP013P067S02.range310_12
        (Slice.join 13655
        GP013P067S02.range310_13
        GP013P067S02.range310_14)))
        (Slice.join 13743
        (Slice.join 13715
        GP013P067S03.range310_15
        GP013P067S03.range310_16)
        (Slice.join 13771
        GP013P067S03.range310_17
        (Slice.join 13799
        GP013P067S03.range310_18
        GP013P067S03.range310_19)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P067Done
