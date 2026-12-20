import Discharge.ShapeCert.Income.GP037P091S00
import Discharge.ShapeCert.Income.GP037P091S01
import Discharge.ShapeCert.Income.GP037P091S02
import Discharge.ShapeCert.Income.GP037P091S03
import Discharge.ShapeCert.Income.GP037P091S04
import Discharge.ShapeCert.Income.GP037P091S05
import Discharge.ShapeCert.Income.GP037P091S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P091Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 37 91 :=
    GP037P091S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 37 91 :=
    (Slice.join 38075
        (Slice.join 37851
        (Slice.join 37655
        (Slice.join 37555
        GP037P091S00.range310_0
        GP037P091S00.range310_1)
        (Slice.join 37731
        GP037P091S00.range310_2
        (Slice.join 37795
        GP037P091S00.range310_3
        GP037P091S00.range310_4)))
        (Slice.join 37951
        (Slice.join 37903
        GP037P091S01.range310_5
        GP037P091S01.range310_6)
        (Slice.join 37995
        GP037P091S01.range310_7
        (Slice.join 38035
        GP037P091S01.range310_8
        GP037P091S01.range310_9))))
        (Slice.join 38243
        (Slice.join 38147
        (Slice.join 38111
        GP037P091S02.range310_10
        GP037P091S02.range310_11)
        (Slice.join 38179
        GP037P091S02.range310_12
        (Slice.join 38211
        GP037P091S02.range310_13
        GP037P091S02.range310_14)))
        (Slice.join 38331
        (Slice.join 38275
        GP037P091S03.range310_15
        (Slice.join 38303
        GP037P091S03.range310_16
        GP037P091S03.range310_17))
        (Slice.join 38359
        GP037P091S03.range310_18
        (Slice.join 38387
        GP037P091S03.range310_19
        GP037P091S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 37 91 :=
    (Slice.join 38159
        (Slice.join 37987
        (Slice.join 37807
        GP037P091S04.range410_0
        (Slice.join 37907
        GP037P091S04.range410_1
        GP037P091S04.range410_2))
        (Slice.join 38051
        GP037P091S04.range410_3
        (Slice.join 38107
        GP037P091S04.range410_4
        GP037P091S05.range410_5)))
        (Slice.join 38291
        (Slice.join 38207
        GP037P091S05.range410_6
        (Slice.join 38251
        GP037P091S05.range410_7
        GP037P091S05.range410_8))
        (Slice.join 38331
        GP037P091S05.range410_9
        (Slice.join 38367
        GP037P091S06.range410_10
        GP037P091S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP037P091Done
