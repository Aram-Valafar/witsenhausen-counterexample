import Discharge.ShapeCert.Income.GP023P076S00
import Discharge.ShapeCert.Income.GP023P076S01
import Discharge.ShapeCert.Income.GP023P076S02
import Discharge.ShapeCert.Income.GP023P076S03
import Discharge.ShapeCert.Income.GP023P076S04
import Discharge.ShapeCert.Income.GP023P076S05
import Discharge.ShapeCert.Income.GP023P076S06
import Discharge.ShapeCert.Income.GP023P076S07
import Discharge.ShapeCert.Income.GP023P076S08

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP023P076Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 23 76 :=
    GP023P076S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 23 76 :=
    (Slice.join 23387
        (Slice.join 23207
        (Slice.join 23123
        (Slice.join 23067
        GP023P076S00.range310_0
        (Slice.join 23095
        GP023P076S00.range310_1
        GP023P076S00.range310_2))
        (Slice.join 23151
        GP023P076S00.range310_3
        (Slice.join 23179
        GP023P076S00.range310_4
        GP023P076S01.range310_5)))
        (Slice.join 23291
        (Slice.join 23235
        GP023P076S01.range310_6
        (Slice.join 23263
        GP023P076S01.range310_7
        GP023P076S01.range310_8))
        (Slice.join 23323
        GP023P076S01.range310_9
        (Slice.join 23355
        GP023P076S02.range310_10
        GP023P076S02.range310_11))))
        (Slice.join 23615
        (Slice.join 23491
        (Slice.join 23419
        GP023P076S02.range310_12
        (Slice.join 23455
        GP023P076S02.range310_13
        GP023P076S02.range310_14))
        (Slice.join 23531
        GP023P076S03.range310_15
        (Slice.join 23571
        GP023P076S03.range310_16
        GP023P076S03.range310_17)))
        (Slice.join 23771
        (Slice.join 23663
        GP023P076S03.range310_18
        (Slice.join 23715
        GP023P076S03.range310_19
        GP023P076S04.range310_20))
        (Slice.join 23911
        (Slice.join 23835
        GP023P076S04.range310_21
        GP023P076S04.range310_22)
        (Slice.join 24011
        GP023P076S04.range310_23
        GP023P076S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 23 76 :=
    (Slice.join 23371
        (Slice.join 23183
        (Slice.join 23111
        (Slice.join 23075
        GP023P076S04.range410_0
        GP023P076S05.range410_1)
        (Slice.join 23147
        GP023P076S05.range410_2
        GP023P076S05.range410_3))
        (Slice.join 23255
        (Slice.join 23219
        GP023P076S05.range410_4
        GP023P076S05.range410_5)
        (Slice.join 23291
        GP023P076S06.range410_6
        (Slice.join 23331
        GP023P076S06.range410_7
        GP023P076S06.range410_8))))
        (Slice.join 23571
        (Slice.join 23463
        (Slice.join 23415
        GP023P076S06.range410_9
        GP023P076S06.range410_10)
        (Slice.join 23515
        GP023P076S07.range410_11
        GP023P076S07.range410_12))
        (Slice.join 23711
        (Slice.join 23635
        GP023P076S07.range410_13
        GP023P076S07.range410_14)
        (Slice.join 23811
        GP023P076S07.range410_15
        (Slice.join 24015
        GP023P076S07.range410_16
        GP023P076S08.range410_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP023P076Done
