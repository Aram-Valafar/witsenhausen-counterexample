import Discharge.ShapeCert.Income.GP039P092S00
import Discharge.ShapeCert.Income.GP039P092S01
import Discharge.ShapeCert.Income.GP039P092S02
import Discharge.ShapeCert.Income.GP039P092S03
import Discharge.ShapeCert.Income.GP039P092S04
import Discharge.ShapeCert.Income.GP039P092S05
import Discharge.ShapeCert.Income.GP039P092S06
import Discharge.ShapeCert.Income.GP039P092S07

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P092Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 39 92 :=
    GP039P092S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 39 92 :=
    (Slice.join 39771
        (Slice.join 39591
        (Slice.join 39507
        (Slice.join 39451
        GP039P092S00.range310_0
        (Slice.join 39479
        GP039P092S00.range310_1
        GP039P092S00.range310_2))
        (Slice.join 39535
        GP039P092S00.range310_3
        (Slice.join 39563
        GP039P092S00.range310_4
        GP039P092S01.range310_5)))
        (Slice.join 39675
        (Slice.join 39619
        GP039P092S01.range310_6
        (Slice.join 39647
        GP039P092S01.range310_7
        GP039P092S01.range310_8))
        (Slice.join 39707
        GP039P092S01.range310_9
        (Slice.join 39739
        GP039P092S02.range310_10
        GP039P092S02.range310_11))))
        (Slice.join 39999
        (Slice.join 39875
        (Slice.join 39803
        GP039P092S02.range310_12
        (Slice.join 39839
        GP039P092S02.range310_13
        GP039P092S02.range310_14))
        (Slice.join 39915
        GP039P092S03.range310_15
        (Slice.join 39955
        GP039P092S03.range310_16
        GP039P092S03.range310_17)))
        (Slice.join 40155
        (Slice.join 40047
        GP039P092S03.range310_18
        (Slice.join 40099
        GP039P092S03.range310_19
        GP039P092S04.range310_20))
        (Slice.join 40295
        (Slice.join 40219
        GP039P092S04.range310_21
        GP039P092S04.range310_22)
        (Slice.join 40395
        GP039P092S04.range310_23
        GP039P092S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 92 :=
    (Slice.join 39675
        (Slice.join 39531
        (Slice.join 39459
        GP039P092S04.range410_0
        (Slice.join 39495
        GP039P092S05.range410_1
        GP039P092S05.range410_2))
        (Slice.join 39603
        (Slice.join 39567
        GP039P092S05.range410_3
        GP039P092S05.range410_4)
        (Slice.join 39639
        GP039P092S05.range410_5
        GP039P092S06.range410_6)))
        (Slice.join 39799
        (Slice.join 39715
        GP039P092S06.range410_7
        (Slice.join 39755
        GP039P092S06.range410_8
        GP039P092S06.range410_9))
        (Slice.join 39899
        (Slice.join 39847
        GP039P092S06.range410_10
        GP039P092S07.range410_11)
        (Slice.join 39955
        GP039P092S07.range410_12
        GP039P092S07.range410_13))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P092Done
